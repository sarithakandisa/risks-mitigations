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

