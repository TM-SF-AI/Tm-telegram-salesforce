import { LightningElement, api, wire } from 'lwc';
import { subscribe}  from 'lightning/empApi';
import { refreshApex } from '@salesforce/apex';
import { MessageContext } from 'lightning/messageService';

import getChatMessagesImprative from '@salesforce/apex/LwcTelegramChatCompController.getChatMessagesImprative';
import getChatMessages from '@salesforce/apex/LwcTelegramChatCompController.getChatMessages';
import createChatMessage from '@salesforce/apex/LwcTelegramChatCompController.createChatMessage';
import getSelectedChatUserData from '@salesforce/apex/LwcTelegramChatCompController.getSelectedChatUserData';

export default class TelegramChatShowChatHistoryComponent extends LightningElement {
    inputtext;
    _selectedChatUserDetails;
    @api callingFromPage = false;
    @api 
    set selectedChatUserDetails(value){
        console.log('New chat id = ' , value);
        if(value){

            console.log('New chat id = ' , JSON.stringify(value));

            this._selectedChatUserDetails = value;
            this.chatId = value.chatId;
            this.tempChatId = this.chatId;
            console.log('New chat id = ' , this.chatId);
            this.refreshApexData(false);
        }
    }

    get selectedChatUserDetails(){
        return this._selectedChatUserDetails;
    }

    wiredallChatMessages = [];
    @api channelName = '/event/TM_Telegram__Telegram_Chat_Notify_Users__e';
    subscription = [];
    payload;
    isShowSpinner;
    chatMessageList;
    isChatEmpty = false;
    chatId;
    tempChatId;
    isGroup;

    @api recordId;

    @wire(MessageContext)
    messageContext;

    get SelectedChatUserName(){
        if(this.selectedChatUserDetails){
            this.chatId = this.selectedChatUserDetails.chatId;
            this.tempChatId = this.chatId;
            return this.selectedChatUserDetails ? this.selectedChatUserDetails.title : '';
        }
    }

    get getMemberCount(){
        if(this.selectedChatUserDetails){
            return this.selectedChatUserDetails.GroupMemberCount;
        }
    }

    // @wire(getChatMessages, { chatId: '$chatId'})
    // wiredChatMessage(alldata) {
    //     this.wiredallChatMessages = alldata;
    //     if (alldata.data) {
    //         console.log(this.chatId + 'Refresh apex called', alldata.data);
    //         //to refresh
    //         this.parseMessages(alldata.data);
    //         this.error = undefined;
    //     } else if (alldata.error) {
    //         console.log('## error :', alldata.error);
    //         this.error = alldata.error;
    //         this.chatMessageList = undefined;
    //     }
    // }

    @wire(getSelectedChatUserData, {caseId: '$recordId'})
    selectedUser({ error, data }) {
        console.log('data=====', this.recordId);

        if(this.recordId){
            if (data && data.length > 0) {
                this.selectedChatUserDetails = data[0];
            } else if (error) {
                
            }
        }
    }

    parseMessages(data){
        //this.chatMessageList = [];
        
        let rows = JSON.parse( JSON.stringify( data ) );

        for ( let i = 0; i < rows.length; i++ ) {  
            let dataParse = rows[ i ];
            if ( dataParse.messageDate ) {
                let dt = new Date( dataParse.messageDate );
                dataParse.messageDate = new Intl.DateTimeFormat( 'en-US' ).format( dt );
            }
        }
        
        this.chatMessageList = rows;

        if (this.chatMessageList.size!=0 ) {
          this.isChatEmpty = true;
        }
        
        var div = this.template.querySelector('.allMessages');
        if(div){
            div.scrollTop = div.scrollHeight - div.clientHeight;
            
        }
    }

    // getChatMessagesImprative(){
    //     getChatMessagesImprative({caseId: this.chatId})
    //     .then(result => {
    //         this.parseMessages(result);
    //     })
    //     .catch(error => {
    //         console.log('New message error : ', error)
    //     });
    // }
    
    // Initializes the component
    connectedCallback() {     
        //this.getSelectedUserData(); 
        // Register error listener     
        this.handleSubscribe();
        
    }

    // Handles subscribe button click
    handleSubscribe() 
    {
        // Callback invoked whenever a new event message is received
        const thisReference = this;
        const messageCallback = (response) => {
            this.payload = JSON.stringify(response);
            console.log('Refreshing apex');
            //refreshApex(this.wiredallChatMessages);
            this.refreshApexData(true);
            // Response contains the payload of the new message received
        };

        // Invoke subscribe method of empApi. Pass reference to messageCallback
        subscribe(this.channelName, -1, messageCallback).then(response => {
            // Response contains the subscription information on subscribe call
            this.subscription = response;
        });
    }

    handleinputtext(event){
        this.inputtext = event.target.value;
    }

    sendmessage(event){
        createChatMessage({chatId : this.chatId, newMessage : this.inputtext})
        .then(result => {
            this.inputtext = '';
            this.getChatMessagesImprative();
            //this.handlePublish();
            
            this.error = undefined;
        })
        .catch(error => {
            console.log('New message error : ', error)
        });
    }

    //On Key Enter
    sendmessageOnEnter(event){
        if ( event.keyCode == 13 )  {
            this.sendmessage();
            event.preventDefault();
        }
    }

    @api
    refreshApexData(isMakeReadMessages){
        this.isShowSpinner = true;
        getChatMessagesImprative({chatId: this.chatId, isUpdateMessages : isMakeReadMessages})
        .then(result => {
            console.log(this.chatId + 'Data=', result);
            this.parseMessages(result);
            this.isShowSpinner = false;
        })
        .catch(error => {
            console.log('New message error : ', error)
        });
        //refreshApex(this.wiredallChatMessages);
    }
    getChatMessagesImprative(){
        //refreshApex(this.wiredallChatMessages); 
        this.refreshApexData(false);
        this.handlePublish();
    }

    handlePublish(){
        console.log('publishing from here');
        const payload = {'chatId' : this.chatId}
        // publish(this.messageContext, refreshMessages, payload);
        console.log('published from here');

        const selectEvent = new CustomEvent('refreshdata', {
            detail: payload
        });
        this.dispatchEvent(selectEvent);
    }

    onScrollHandle(event){
        
        /*var top = event.target.scrollTop;
        var sc = event.target.scrollHeight - event.target.offsetHeight;
        top = Math.abs(Math.trunc(top));
        console.log('top: ' + top);
        console.log('scrollHeight: ' +sc);
        
        if(this.chatMessageList.length > 0 && (top === sc || top-1 === sc)){
            var chatMessages = this.chatMessageList[this.chatMessageList.length - 1].chatMessages;
            this.currentRecordId = chatMessages[chatMessages.length - 1].recordId;
            console.log('## record id :', this.currentRecordId);
        }*/
    }
}