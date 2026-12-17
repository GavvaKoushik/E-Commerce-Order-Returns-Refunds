import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';
import { getRelatedListCount, getRelatedListRecords } from 'lightning/uiRelatedListApi';
import STATUS from '@salesforce/schema/Return_Request__c.Return_Status__c';
import REFUND from '@salesforce/schema/Return_Request__c.Total_Eligible_Refund__c';
import ORDER_REFERENCE from '@salesforce/schema/Return_Request__c.Order__r.Order_Reference__c';
import ORDER_NAME from '@salesforce/schema/Return_Request__c.Order__r.Name';

export default class ReturnSummary extends LightningElement {
    @api recordId;
    @wire(getRecord, { recordId: '$recordId', fields: [STATUS, REFUND], optionalFields: [ORDER_REFERENCE, ORDER_NAME] }) record;
    @wire(getRelatedListCount, { parentRecordId: '$recordId', relatedListId: 'Return_Items__r' }) items;
    @wire(getRelatedListRecords, { parentRecordId: '$recordId', relatedListId: 'Refund_Instructions__r', fields: ['Refund_Instruction__c.Refund_Status__c'], pageSize: 199 }) refunds;
    get status() { return getFieldValue(this.record.data, STATUS) || 'Not set'; }
    get refund() { return getFieldValue(this.record.data, REFUND) || 0; }
    get orderReference() { return getFieldValue(this.record.data, ORDER_REFERENCE) || getFieldValue(this.record.data, ORDER_NAME) || 'Not available'; }
    get itemCount() { return this.items.data ? (this.items.data.count >= 20 ? '20 or more' : this.items.data.count) : 'Unavailable'; }
    get hasError() { return Boolean(this.record.error || this.items.error || this.refunds.error); }
    get nextAction() {
        const refunds = this.refunds.data?.records || [];
        if (refunds.some((row) => row.fields.Refund_Status__c.value === 'Pending Approval')) return 'Manager approval is pending for a refund instruction.';
        if (refunds.some((row) => row.fields.Refund_Status__c.value === 'Approved')) return 'An approved refund instruction is awaiting finance processing.';
        const actions = {
            'Submitted': 'Next: arrange pickup or drop-off.',
            'Pickup Scheduled': 'Next: receive the returned items.',
            'Received': 'Next: complete warehouse inspection.',
            'Inspection Complete': 'Next: review the refund.',
            'Refund Review': 'Next: review the refund and any required approval.',
            'Refund Approved': 'Next: finance processes the refund.',
            'Refund Completed': 'Next: close the return.',
            'Rejected': 'Next: follow up with the customer.'
        };
        return actions[this.status] || 'Review the return details for the next action.';
    }
}
