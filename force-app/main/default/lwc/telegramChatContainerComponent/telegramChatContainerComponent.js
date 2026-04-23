import { LightningElement } from 'lwc';
export default class TelegramChatContainerComponent extends LightningElement {
    selectedChatRowDetails;

    get SelectedChatUserName(){
        if(this.selectedChatRowDetails){
            return this.selectedChatRowDetails ? this.selectedChatRowDetails.title : '';
        }
    }

    handleChatSelect(event){
        
        this.selectedChatRowDetails = JSON.parse(JSON.stringify(event.detail));
        // this.template.querySelector('c-telegram-chat-show-chat-history-component').refreshApexData();
        
    }   
    
    handleRefreshData(event){
        console.log('this is updating testing');
        this.template.querySelector('c-telegram-chat-show-all-group-chat-details-component').getChatSearchUsersImprative();
    }
}