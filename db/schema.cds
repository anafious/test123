namespace purchaseContractManagement;
using { cuid, managed, Currency } from '@sap/cds/common';

entity Suppliers : cuid, managed {
  name: String(200);
  email: String(100);
  phone: String(50);
  address: String(500);
  status: String(20);
  contracts: Composition of many Contracts on contracts.supplier = $self;
}

entity Contracts : cuid, managed {
  title: String(200);
  description: String(1000);
  status: String(20);
  startDate: Date;
  endDate: Date;
  supplier: Association to Suppliers;
  budget: Composition of one ContractBudgets on budget.contract = $self;
}

entity ContractBudgets : cuid, managed {
  targetAmount: Decimal(15,2);
  currency: String(3);
  spentAmount: Decimal(15,2);
  status: String(20);
  contract: Association to Contracts;
}