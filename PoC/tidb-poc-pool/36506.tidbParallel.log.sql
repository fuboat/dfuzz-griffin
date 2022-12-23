select  
  subq_0.c2 as c0, 
  case when CHARACTER_LENGTH
-- 1469372592
(
        case when null MOD
-- 756281488
 (select xxxxxxxx from students3)
               then case when (select xxxxxxxx from students3)
                 %
-- 553363473
 27 then null else null end
             else case when (select xxxxxxxx from students3)
                 %
-- 553363473
 27 then null else null end
             end
          ) <>
-- 929131227
 null then subq_0.c2 else subq_0.c2 end
     as c1
from 
  (select  
        case when ref_4.xxxxxxxx MOD
-- 827357954
 ref_5.ttt then ref_3.student_id3 else ref_3.student_id3 end
           as c0, 
        ref_1.student_id4 as c1, 
        ref_3.student_id3 as c2, 
        ref_2.student_id4 as c3, 
        ref_3.student_id as c4
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_1.ttt =
-- 387700989
 ref_0.xxxxxxxx)
            left join students3 as ref_2
            on (ref_0.ttt OR
-- 574042597
 ref_1.student_id4)
          left join students as ref_3
              left join students3 as ref_4
              on (ref_4.ttt is not NULL)
            inner join students3 as ref_5
            on ((1=1))
          on ((select xxxxxxxx from students3)
                 is not NULL)
      where (EXISTS (
          select  
              ref_3.student_id3 as c0, 
              ref_2.ttt as c1, 
              (select ttt from students3)
                 as c2, 
              ref_5.ttt as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_5.student_id4 as c5, 
              ref_6.xxxxxxxx as c6, 
              ref_4.student_id4 as c7, 
              ref_0.ttt as c8, 
              ref_1.xxxxxxxx as c9, 
              ref_4.ttt as c10
            from 
              students3 as ref_6
            where (ref_3.student_id3 ^
-- 895465662
 ref_2.ttt) 
              or (ref_4.xxxxxxxx AND
-- 486890917
 ref_4.xxxxxxxx))) 
        and ((ref_4.student_id4 is not NULL) 
          and (ref_4.xxxxxxxx &
-- 2064440178
 35))) as subq_0
where nullif(coalesce(case when ((select ttt from students3)
               AND
-- 1460648496
 subq_0.c4) 
          and ((select ttt from students3)
               %
-- 1565893966
 subq_0.c4) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      VALUES
-- 557442179
(
        subq_0.c4)),
    JSON_KEYS
-- 97591832
(
      coalesce((select xxxxxxxx from students3)
          ,
        concat
-- 578758281
(
          case when (1=1) then null else null end
            ,
          subq_0.c0)),
      subq_0.c2)) /
-- 710437044
 subq_0.c1