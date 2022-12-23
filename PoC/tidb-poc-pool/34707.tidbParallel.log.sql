select  
  nullif(subq_1.c0,
    subq_1.c1) as c0, 
  subq_1.c1 as c1, 
  coalesce(subq_1.c1,
    subq_1.c0) as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  WEEKDAY
-- 1433228254
(
    case when (select student_id from students)
           <
-- 462246210
 ADDTIME
-- 1723942034
(
          null,
          subq_1.c2) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) as c4, 
  subq_1.c2 as c5, 
  subq_1.c1 as c6, 
  subq_1.c1 as c7, 
  subq_1.c0 as c8
from 
  (select  
        subq_0.c0 as c0, 
        case when (ref_5.student_id2 is not NULL) 
            and (ref_5.student_id is NULL) then ref_3.student_id3 else ref_3.student_id3 end
           as c1, 
        ref_1.ttt as c2, 
        ref_3.student_id2 as c3
      from 
        students as ref_0
                  right join students3 as ref_1
                  on (ref_0.student_id LIKE
-- 1388748132
 ref_1.student_id4)
                right join students as ref_2
                  inner join students as ref_3
                  on ((1=1))
                on (((1<>1)) 
                    and (ref_0.student_id2 is not NULL))
              left join students3 as ref_4
              on (ref_3.student_id2 = ref_4.student_id4 )
            right join students as ref_5
            on (ref_4.xxxxxxxx %
-- 946203277
 ref_4.xxxxxxxx)
          right join (select  
                ref_6.student_id3 as c0, 
                ref_6.student_id2 as c1, 
                ref_6.student_id2 as c2, 
                ref_6.student_id2 as c3
              from 
                students as ref_6
              where (1=1)) as subq_0
          on (ref_1.student_id4 is not NULL)
      where coalesce(ref_2.student_id2,
          VALUES
-- 96070162
(
            ref_2.student_id3)) >
-- 2062468989
 ref_1.ttt) as subq_1
where ((subq_1.c2 /
-- 993799694
 null) 
    and (subq_1.c2 <
-- 1087130583
 case when subq_1.c2 LIKE
-- 1927874975
 case when subq_1.c2 LIKE
-- 596465195
 subq_1.c2 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             then subq_1.c2 else subq_1.c2 end
        )) 
  and (case when (subq_1.c1 !=
-- 1682671528
 subq_1.c2) 
        and (subq_1.c1 AND
-- 627154520
 48) then coalesce(case when (1<>1) then null else null end
          ,
        TAN
-- 1452595551
(
          subq_1.c2)) else coalesce(case when (1<>1) then null else null end
          ,
        TAN
-- 1452595551
(
          subq_1.c2)) end
       =
-- 1862161669
 case when subq_1.c2 !=
-- 291164104
 subq_1.c0 then null else null end
      )