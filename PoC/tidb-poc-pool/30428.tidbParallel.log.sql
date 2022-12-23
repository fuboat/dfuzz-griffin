select  
  (select student_id2 from students)
     as c0, 
  subq_0.c6 as c1, 
  subq_0.c5 as c2, 
  subq_0.c6 as c3, 
  subq_0.c7 as c4, 
  subq_0.c1 as c5, 
  subq_0.c7 as c6, 
  coalesce(subq_0.c5,
    subq_0.c0) as c7, 
  subq_0.c4 as c8, 
  subq_0.c5 as c9, 
  subq_0.c5 as c10, 
  case when (subq_0.c2 &&
-- 601396580
 subq_0.c2) 
      and (((1<>1)) 
        and ((EXISTS (
            select  
                subq_0.c6 as c0, 
                ref_4.xxxxxxxx as c1, 
                25 as c2, 
                ref_4.xxxxxxxx as c3, 
                ref_4.xxxxxxxx as c4, 
                ref_4.ttt as c5, 
                subq_0.c4 as c6, 
                subq_0.c0 as c7, 
                subq_0.c5 as c8, 
                subq_0.c5 as c9, 
                ref_4.student_id4 as c10, 
                subq_0.c3 as c11, 
                subq_0.c5 as c12, 
                ref_4.student_id4 as c13, 
                ref_4.student_id4 as c14, 
                (select student_id3 from students)
                   as c15, 
                subq_0.c6 as c16
              from 
                students3 as ref_4
              where subq_0.c5 <
-- 1017309884
 subq_0.c3)) 
          and (((subq_0.c5 <>
-- 417672071
 subq_0.c1) 
              or (subq_0.c5 *
-- 1455660613
 subq_0.c0)) 
            or (((((select xxxxxxxx from students3)
                       OR
-- 232970514
 (select xxxxxxxx from students3)
                      ) 
                  and (null ^
-- 1174425672
 subq_0.c5)) 
                and (((select xxxxxxxx from students3)
                       AND
-- 494106348
 94) 
                  and ((subq_0.c7 XOR
-- 1353968635
 subq_0.c4) 
                    and (subq_0.c2 is NULL)))) 
              or ((subq_0.c4 >=
-- 146092376
 (select ttt from students3)
                    ) 
                or (subq_0.c3 is NULL)))))) then (select ttt from students3)
       else (select ttt from students3)
       end
     as c11, 
  case when subq_0.c3 MOD
-- 1711670882
 nullif((select xxxxxxxx from students3)
          ,
        coalesce(power
-- 1468799843
(
            subq_0.c5,
            (select xxxxxxxx from students3)
              ),
          null)) then subq_0.c4 else subq_0.c4 end
     as c12, 
  subq_0.c4 as c13, 
  case when CONCAT
-- 1678730970
(
        case when (select xxxxxxxx from students3)
               >=
-- 1842734373
 null then subq_0.c7 else subq_0.c7 end
          ,
        subq_0.c4) >
-- 724241990
 case when (EXISTS (
            select  
                subq_0.c4 as c0, 
                ref_5.student_id3 as c1, 
                ref_5.student_id3 as c2, 
                subq_0.c2 as c3, 
                subq_0.c4 as c4
              from 
                students as ref_5
              where subq_0.c7 !=
-- 212081925
 (select xxxxxxxx from students3)
                  )) 
          and (EXISTS (
            select  
                (select xxxxxxxx from students3)
                   as c0, 
                ref_6.student_id as c1
              from 
                students as ref_6
              where ((subq_0.c2 LIKE
-- 652055793
 (select xxxxxxxx from students3)
                      ) 
                  and ((subq_0.c3 is not NULL) 
                    and (subq_0.c0 is not NULL))) 
                and ((ref_6.student_id %
-- 1526901068
 subq_0.c0) 
                  and ((1=1))))) then subq_0.c1 else subq_0.c1 end
         then subq_0.c5 else subq_0.c5 end
     as c14, 
  subq_0.c0 as c15, 
  subq_0.c1 as c16, 
  subq_0.c6 as c17, 
  (select student_id from students)
     as c18, 
  18 as c19, 
  subq_0.c2 as c20, 
  SHA2
-- 1550380367
(
    subq_0.c1,
    subq_0.c6) as c21, 
  subq_0.c4 as c22, 
  subq_0.c0 as c23, 
  subq_0.c5 as c24, 
  lower
-- 173511146
(
    subq_0.c5) as c25, 
  subq_0.c1 as c26, 
  JSON_VALID
-- 1285268496
(
    subq_0.c5) as c27, 
  subq_0.c6 as c28, 
  (select student_id2 from students)
     as c29
from 
  (select  
        ref_0.ttt as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id4 as c2, 
        VALUES
-- 462216090
(
          ref_2.xxxxxxxx) as c3, 
        ref_2.ttt as c4, 
        ref_2.ttt as c5, 
        ref_1.student_id3 as c6, 
        ref_0.student_id4 as c7
      from 
        students3 as ref_0
          right join students as ref_1
            right join students3 as ref_2
              left join students as ref_3
              on ((select student_id4 from students3)
                     AND
-- 461669460
 ref_2.xxxxxxxx)
            on (ref_2.xxxxxxxx &&
-- 2033279397
 ref_2.ttt)
          on (ref_3.student_id2 is not NULL)
      where ref_0.xxxxxxxx OR
-- 495169080
 ref_1.student_id2) as subq_0
where coalesce((select student_id2 from students)
      ,
    case when subq_0.c1 is not NULL then subq_0.c3 else subq_0.c3 end
      ) is NULL