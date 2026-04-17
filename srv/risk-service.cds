using {riskmanagement as rm} from '../db/schema';


@path: 'service/risk'
service RiskService {

  @odata.draft.enabled
  entity Risks       as
    projection on rm.Risks {
      *,
      case
        when prio_code = 'H'
             then 3
        when prio_code = 'M'
             then 2
        when prio_code = 'L'
             then 1
        else 0
      end as statuscritically : Integer
    };

  @odata.draft.enabled
  entity Mitigations as projection on rm.Mitigations;

};

annotate  RiskService.Mitigations with @(UI:{

HeaderInfo  : {
    $Type : 'UI.HeaderInfoType',
    TypeName : 'Mitigation information',
    TypeNamePlural : 'Mitigation information',
},
 LineItem             : [
    {
      $Type: 'UI.DataField',
      Value: ID
    },
    {
      $Type: 'UI.DataField',
      Value: descr
    },
    {
      $Type: 'UI.DataField',
      Value: owner
    },
    {
      $Type      : 'UI.DataField',
      Value      : timeline
   
    },
 ],
      FieldGroup #MitigationData: {
    $Type: 'UI.FieldGroupType',
    Label: 'Mitigation Data',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: ID,
        Label:'ID'
      },
      {
        $Type: 'UI.DataField',
        Value: descr,
        Label:'descr'
      },
      {
        $Type: 'UI.DataField',
        Value: owner,
          Label:'owner'
      },
      {
        $Type: 'UI.DataField',
        Value: timeline,
          Label:'timeline'
      },
    ]
  },
  FieldGroup #AdminData: {
    $Type: 'UI.FieldGroupType',
    Label: 'Admin Data',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: createdBy
      },
      {
        $Type: 'UI.DataField',
        Value: createdAt
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedBy
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedAt
      },
      {
        $Type: 'UI.DataField',
        Value: imp
      }
    ]
  },
  Facets               : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Admin Data',
      Target: '@UI.FieldGroup#AdminData'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Mitigation Data',
      Target: '@UI.FieldGroup#MitigationData'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : ' Risk Data',
      Target: 'risks/@UI.LineItem'
    },

  ]

});



annotate RiskService.Risks with @(UI: {
  HeaderInfo           : {
    $Type         : 'UI.HeaderInfoType',
    TypeNamePlural: 'Risksmanagement',
  },
  LineItem             : [
    {
      $Type: 'UI.DataField',
      Value: ID
    },
    {
      $Type: 'UI.DataField',
      Value: title
    },
    {
      $Type: 'UI.DataField',
      Value: owner
    },
    {
      $Type      : 'UI.DataField',
      Value      : prio_code,
      Criticality: statuscritically
    },
    {
      $Type: 'UI.DataField',
      Value: impact
    },

  ],

  FieldGroup #BasicData: {
    $Type: 'UI.FieldGroupType',
    Label: 'Basic Data',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: ID,
        Label:'ID'
      },
      {
        $Type: 'UI.DataField',
        Value: title,
        Label:'TITLE'
      },
      {
        $Type: 'UI.DataField',
        Value: owner,
          Label:'OWNER'
      },
      {
        $Type: 'UI.DataField',
        Value: prio_code,
          Label:'PRIO_CODE'
      },
      {
        $Type: 'UI.DataField',
        Value: impact,
          Label:'IMPACT'
      }
    ]
  },
  FieldGroup #AdminData: {
    $Type: 'UI.FieldGroupType',
    Label: 'Admin Data',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: createdBy
      },
      {
        $Type: 'UI.DataField',
        Value: createdAt
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedBy
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedAt
      },
      {
        $Type: 'UI.DataField',
        Value: imp
      }
    ]
  },
  Facets               : [
   
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Basic Data',
      Target: '@UI.FieldGroup#BasicData'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Admin Data',
      Target: '@UI.FieldGroup#AdminData'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : ' Mitigation Data',
      Target: 'miti/@UI.FieldGroup#MitigationData'
    },
  ]
});
