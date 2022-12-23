select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  case when case when subq_0.c1 ||
-- 1725138377
 subq_0.c0 then (select ttt from students3)
           else (select ttt from students3)
           end
         &&
-- 1330573317
 ADDDATE
-- 1910858270
(
        subq_0.c0,
        null) then subq_0.c1 else subq_0.c1 end
     as c2
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_4.student_id2 as c1
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.ttt = ref_1.ttt )
          right join students as ref_2
              inner join students as ref_3
              on ((select ttt from students3)
                     XOR
-- 993967637
 null)
            left join students as ref_4
            on ((select xxxxxxxx from students3)
                   *
-- 155324914
 ref_3.student_id)
          on ((1=1))
      where case when ref_1.ttt MOD
-- 1516266761
 ref_2.student_id then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           is NULL) as subq_0
where case when (1<>1) then case when VALUES
-- 1612071710
(
          subq_0.c1) is NULL then nullif(null,
        case when subq_0.c1 <>
-- 1943327684
 subq_0.c1 then null else null end
          ) else nullif(null,
        case when subq_0.c1 <>
-- 1943327684
 subq_0.c1 then null else null end
          ) end
       else case when VALUES
-- 1612071710
(
          subq_0.c1) is NULL then nullif(null,
        case when subq_0.c1 <>
-- 1943327684
 subq_0.c1 then null else null end
          ) else nullif(null,
        case when subq_0.c1 <>
-- 1943327684
 subq_0.c1 then null else null end
          ) end
       end
     MOD
-- 1516266761
 100