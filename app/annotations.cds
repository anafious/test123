using { ContractService } from '../srv/service.cds';

annotate ContractService.Suppliers with @UI.HeaderInfo: { TypeName: 'Supplier', TypeNamePlural: 'Suppliers' };
annotate ContractService.Suppliers with @UI.DataPoint #status: {
  Value: status,
  Title: 'Status',
};
annotate ContractService.Suppliers with {
  name @title: 'Supplier Name';
  email @title: 'Email Address';
  phone @title: 'Phone Number';
  address @title: 'Address';
  status @title: 'Status';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate ContractService.Suppliers with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: phone },
 { $Type: 'UI.DataField', Value: address },
 { $Type: 'UI.DataField', Value: status }
];

annotate ContractService.Suppliers with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: phone },
 { $Type: 'UI.DataField', Value: address },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate ContractService.Suppliers with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#status' }
];

annotate ContractService.Suppliers with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate ContractService.Contracts with @UI.HeaderInfo: { TypeName: 'Contract', TypeNamePlural: 'Contracts' };
annotate ContractService.Contracts with {
  supplier @Common.ValueList: {
    CollectionPath: 'Suppliers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: supplier_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'name'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'phone'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'address'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate ContractService.Contracts with @UI.DataPoint #status: {
  Value: status,
  Title: 'Status',
};
annotate ContractService.Contracts with {
  title @title: 'Contract Title';
  description @title: 'Description';
  status @title: 'Status';
  startDate @title: 'Start Date';
  endDate @title: 'End Date';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate ContractService.Contracts with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: title },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: startDate },
 { $Type: 'UI.DataField', Value: endDate },
    { $Type: 'UI.DataField', Label: 'Supplier', Value: supplier_ID }
];

annotate ContractService.Contracts with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: title },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: startDate },
 { $Type: 'UI.DataField', Value: endDate },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy },
    { $Type: 'UI.DataField', Label: 'Supplier', Value: supplier_ID }
  ]
};

annotate ContractService.Contracts with {
  supplier @Common.Label: 'Supplier'
};

annotate ContractService.Contracts with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#status' }
];

annotate ContractService.Contracts with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate ContractService.Contracts with @UI.SelectionFields: [
  supplier_ID
];

annotate ContractService.ContractBudgets with @UI.HeaderInfo: { TypeName: 'Contract Budget', TypeNamePlural: 'Contract Budgets' };
annotate ContractService.ContractBudgets with {
  contract @Common.ValueList: {
    CollectionPath: 'Contracts',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: contract_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'title'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'description'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'startDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'endDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate ContractService.ContractBudgets with @UI.DataPoint #targetAmount: {
  Value: targetAmount,
  Title: 'Target Amount',
};
annotate ContractService.ContractBudgets with @UI.DataPoint #spentAmount: {
  Value: spentAmount,
  Title: 'Spent Amount',
};
annotate ContractService.ContractBudgets with @UI.DataPoint #status: {
  Value: status,
  Title: 'Status',
};
annotate ContractService.ContractBudgets with {
  targetAmount @title: 'Target Amount';
  currency @title: 'Currency';
  spentAmount @title: 'Spent Amount';
  status @title: 'Status';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate ContractService.ContractBudgets with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: targetAmount },
 { $Type: 'UI.DataField', Value: currency },
 { $Type: 'UI.DataField', Value: spentAmount },
 { $Type: 'UI.DataField', Value: status },
    { $Type: 'UI.DataField', Label: 'Contract', Value: contract_ID }
];

annotate ContractService.ContractBudgets with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: targetAmount },
 { $Type: 'UI.DataField', Value: currency },
 { $Type: 'UI.DataField', Value: spentAmount },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy },
    { $Type: 'UI.DataField', Label: 'Contract', Value: contract_ID }
  ]
};

annotate ContractService.ContractBudgets with {
  contract @Common.Label: 'Contract'
};

annotate ContractService.ContractBudgets with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#targetAmount' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#spentAmount' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#status' }
];

annotate ContractService.ContractBudgets with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate ContractService.ContractBudgets with @UI.SelectionFields: [
  contract_ID
];