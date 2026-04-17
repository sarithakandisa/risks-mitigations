
namespace riskmanagement;
using { managed } from '@sap/cds/common';

entity Mitigations : managed {
  key ID       : UUID @(Core.Computed : true);
  descr        : String;
  owner        : String;
  timeline     : String;

  // ONE Mitigation → MANY Risks
  risks        : Association to many Risks
                 on risks.miti = $self;
}

entity Risks : managed {
  key ID          : UUID @(Core.Computed : true);
  title           : String(100);
  owner           : String;
  prio_code       : String(5);
  descr           : String;
  impact          : Integer;
  criticality     : Integer;

  // MANY Risks → ONE Mitigation
  miti            : Association to Mitigations;
}

