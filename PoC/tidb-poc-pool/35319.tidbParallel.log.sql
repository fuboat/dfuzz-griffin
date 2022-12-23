select  
  JSON_OBJECT
-- 47830643
(
    null,
    nullif(nullif((select xxxxxxxx from students3)
          ,
        nullif(null,
          (select xxxxxxxx from students3)
            )),
      case when power
-- 1115296009
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c1) =
-- 917679292
 subq_0.c1 then case when (1=1) then null else null end
           else case when (1=1) then null else null end
           end
        )) as c0
from 
  (select  
        88 as c0, 
        JSON_QUOTE
-- 1138259617
(
          case when (null &
-- 855636226
 ref_0.ttt) 
              or (ref_0.xxxxxxxx LIKE
-- 1900553541
 ref_5.student_id4) then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
            ) as c1, 
        ref_3.student_id3 as c2
      from 
        students3 as ref_0
            right join students as ref_1
            on ((ref_1.student_id2 OR
-- 826047641
 ref_1.student_id2) 
                or (ref_0.xxxxxxxx is NULL))
          right join students3 as ref_2
              inner join students as ref_3
                  right join students as ref_4
                  on (ref_3.student_id = ref_4.student_id )
                left join students3 as ref_5
                on ((ref_4.student_id3 is NULL) 
                    and ((select ttt from students3)
                         is NULL))
              on (76 |
-- 1344593499
 ref_2.ttt)
            left join students3 as ref_6
            on (81 is not NULL)
          on (ref_0.xxxxxxxx is NULL)
      where EXISTS (
        select  
            ref_2.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2, 
            ref_6.ttt as c3, 
            ref_7.student_id2 as c4, 
            ref_3.student_id as c5
          from 
            students as ref_7
              inner join students as ref_8
              on (ref_0.ttt XOR
-- 1584710873
 ref_7.student_id)
          where (ref_6.student_id4 is NULL) 
            or (ref_2.ttt |
-- 395279207
 ref_0.xxxxxxxx))) as subq_0
where (subq_0.c1 is NULL) 
  or (null XOR
-- 1336092622
 nullif(case when null XOR
-- 1943003493
 subq_0.c1 then null else null end
        ,
      (select xxxxxxxx from students3)
        ))