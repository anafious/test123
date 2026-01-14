using { purchaseContractManagement } from '../db/schema.cds';

service ContractService {
  entity Suppliers as projection on purchaseContractManagement.Suppliers;
  
  entity Contracts as projection on purchaseContractManagement.Contracts;
  
  @odata.draft.enabled
  entity ContractBudgets as projection on purchaseContractManagement.ContractBudgets;
}