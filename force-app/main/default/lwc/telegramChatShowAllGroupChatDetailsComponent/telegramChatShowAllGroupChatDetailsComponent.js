import { LightningElement, api, track, wire } from 'lwc';
import USER_ID from '@salesforce/user/Id';
import { subscribe, unsubscribe, onError, setDebugFlag, isEmpEnabled }  from 'lightning/empApi';
import getActiveSearchChatUsers from '@salesforce/apex/LwcTelegramChatCompController.getSearchChatUsers';
import getSearchChatUsersImprative from '@salesforce/apex/LwcTelegramChatCompController.getSearchChatUsersImprative';
import updateMessageStatus from '@salesforce/apex/LwcTelegramChatCompController.updateMessageStatus';
const DELAY = 300;
import { refreshApex } from '@salesforce/apex';
//import { subscribe, MessageContext } from 'lightning/messageService';
import {  MessageContext } from 'lightning/messageService';
import refreshMessages from '@salesforce/messageChannel/refreshMessages__c';


export default class TelegramChatShowAllGroupChatDetailsComponentCopy extends LightningElement {
    @api userId = USER_ID;
    @api timeString;
    @api message;
    @api error;
    @api isChatActive = false;
    @api isTyping = false;
    @api selecteduser;
    @api channelName = '/event/TM_Telegram__Telegram_Chat_Notify_Users__e';
    subscription = null;
    previousSelectedEvent = null;
    @wire(MessageContext)
    messageContext;

    isTyping;
    displayChatUserList;
  
    _socketIoInitialized = false;
    _socket;

    displaySearchChatUserList;
    allUsersDataList;
    selectedChatUserDetails;
    searchKey = '';
    
    // Standard lifecycle hooks used to subscribe and unsubsubscribe to the message channel
    connectedCallback() {
        //this.subscribeToMessageChannel();
        this.handleSubscribe();
    }

    // Encapsulate logic for Lightning message service subscribe and unsubsubscribe
    subscribeToMessageChannel() {
        console.log('Coming till here');
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                refreshMessages,
                (message) => this.handleMessage(message)
                
            );
        }
    }

    handleMessage(message){
        this.getChatSearchUsersImprative();
    }

    handleKeyChange(event) {
        // Debouncing this method: Do not update the reactive property as long as this function is
        // being called within a delay of DELAY. This is to avoid a very large number of Apex method calls.
        window.clearTimeout(this.delayTimeout);
        const searchKey = event.target.value;
        this.delayTimeout = setTimeout(() => {
            this.searchKey = searchKey;
        }, DELAY);
    }

     // Handles subscribe button click
     handleSubscribe() {
        // Callback invoked whenever a new event message is received
        const thisReference = this;
        const messageCallback = (response) => {
            console.log('Refreshing apex left component');
            this.payload = JSON.stringify(response);
            this.updateMessageStatusGetMessages();
            // Response contains the payload of the new message received
        };

        // Invoke subscribe method of empApi. Pass reference to messageCallback
        subscribe(this.channelName, -1, messageCallback).then(response => {
            // Response contains the subscription information on subscribe call
            this.subscription = response;
        });
    }

    @wire(getActiveSearchChatUsers,{titleNameParamInApex: '$searchKey'})
    wiredSearchChatUsers(allUsersData) {
        console.log('## Data in left = ', allUsersData);
        if (allUsersData.data) {
            console.log('## success')
            this.displaySearchChatUserList = allUsersData.data;
            console.log('## displaySearchChatUserList : ', this.displaySearchChatUserList);
            this.allUsersDataList = allUsersData;
            this.error = undefined;
        } else if (allUsersData.error) {
            this.error = error;
            this.displaySearchChatUserList = undefined;
            console.log('### error :', error);
        }
    }
 
    onChatItemClicked(event){
        this.selectedChatUserDetails = this.displaySearchChatUserList[event.target.dataset.item];
        const selectEvent = new CustomEvent('chatselect', {
            detail: this.selectedChatUserDetails
        });
        this.dispatchEvent(selectEvent);

        if(this.selectedChatUserDetails.newMsgCount && this.selectedChatUserDetails.newMsgCount > 0){
            // Update Message Status 'New' to 'Read' on chat click
            // updateMessageStatus({chatId : this.selectedChatUserDetails.chatId})
            // .then(result => {

            //     this.getChatSearchUsersImprative();
            //     this.error = undefined;
            // })
            // .catch(error => {
            //     console.log('New message error : ', error);
            // });
            this.updateMessageStatusGetMessages();
        }
        
    }

    updateMessageStatusGetMessages(){
        if(this.selectedChatUserDetails){
            console.log('ABC=====' + this.selectedChatUserDetails.chatId);
            updateMessageStatus({chatId : this.selectedChatUserDetails.chatId})
            .then(result => {
                //this.displaySearchChatUserList = result;
                this.getChatSearchUsersImprative();
                this.error = undefined;
            })
            .catch(error => {
                console.log('New message error : ', error);
            });
        }else{
            this.getChatSearchUsersImprative();
        }
        
    }

    //Highlight start
  //  onChatItemSelect(event){
        //chatId = event.currentTarget.dataset.id;
        /*let firstClass = this.template.querySelector(".onHover_1_left");
        console.log('## firstClass:',firstClass);
        var elems = document.getElementsByClassName("clickedTile");
        console.log( 'XXXXXXXXXX102' +elems);
        if(elems !==null){
         elems.classList.remove("clickedTile");
        }
        applyClickedTile();*/

   //     try {
        //    if(this.previousSelectedEvent){
                // this.previousSelectedEvent.target.classList.remove('clickedTile');
                // var element = this.previousSelectedEvent.target.closest("li");
                // element.classList.remove("clickedTile");   
         //   }
            // event.target.classList.add('clickedTile');
            // var element = event.target.closest("li");
            // element.classList.add("clickedTile");
            // this.previousSelectedEvent = event;    
    //    } catch (error) {
    //        console.log(error);
   //     }
        
 //   }

   // applyClickedTile(event){
       
    //    event.target.classList.add('clickedTile');
   //     var element = event.target.closest("li");
   //     element.classList.add("clickedTile");

             /*this.template.querySelectorAll('c-ma-case-list-item').forEach(item => {
                if (item.macase.Id === caseId) {
                    item[property] = true;
                } else {
                    item[property] = false;
                }
            });*/
        
  //  }
    
    //Highlight end
    @api
    getChatSearchUsersImprative()
    {
        refreshApex(this.allUsersDataList);
    }

}