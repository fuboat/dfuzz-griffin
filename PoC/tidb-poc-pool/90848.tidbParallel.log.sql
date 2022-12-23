select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  PERIOD_ADD
-- 649830540
(
    (select ttt from students3)
      ,
    (select ttt from students3)
      ) as c2, 
  case when (1<>1) then subq_0.c4 else subq_0.c4 end
     as c3, 
  subq_0.c3 as c4, 
  ceil
-- 493173797
(
    case when subq_0.c2 is NULL then case when EXISTS (
          select  
              ref_7.student_id as c0, 
              ref_7.student_id3 as c1, 
              subq_0.c2 as c2, 
              subq_0.c0 as c3, 
              subq_0.c1 as c4, 
              subq_0.c4 as c5, 
              ref_7.student_id2 as c6, 
              subq_0.c1 as c7, 
              ref_7.student_id2 as c8, 
              ref_7.student_id2 as c9
            from 
              students as ref_7
            where (EXISTS (
                select  
                    subq_0.c1 as c0, 
                    ref_7.student_id3 as c1, 
                    ref_8.student_id4 as c2, 
                    subq_0.c4 as c3, 
                    ref_7.student_id3 as c4, 
                    (select student_id2 from students)
                       as c5, 
                    ref_8.student_id4 as c6, 
                    99 as c7, 
                    ref_7.student_id3 as c8, 
                    subq_0.c1 as c9
                  from 
                    students3 as ref_8
                  where (((1<>1)) 
                      and (ref_7.student_id <>
-- 1069755936
 94)) 
                    or ((select student_id from students)
                         |
-- 378469911
 ref_8.ttt))) 
              or ((ref_7.student_id is NULL) 
                or (((1<>1)) 
                  and (EXISTS (
                    select  
                        subq_0.c4 as c0, 
                        ref_9.student_id as c1, 
                        ref_9.student_id2 as c2, 
                        ref_7.student_id as c3, 
                        ref_7.student_id3 as c4, 
                        subq_0.c1 as c5, 
                        ref_9.student_id3 as c6, 
                        subq_0.c1 as c7, 
                        ref_7.student_id2 as c8, 
                        ref_7.student_id3 as c9, 
                        subq_0.c0 as c10, 
                        subq_0.c2 as c11, 
                        ref_7.student_id3 as c12, 
                        subq_0.c1 as c13, 
                        ref_7.student_id as c14
                      from 
                        students as ref_9
                      where ref_7.student_id3 is not NULL))))) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when EXISTS (
          select  
              ref_7.student_id as c0, 
              ref_7.student_id3 as c1, 
              subq_0.c2 as c2, 
              subq_0.c0 as c3, 
              subq_0.c1 as c4, 
              subq_0.c4 as c5, 
              ref_7.student_id2 as c6, 
              subq_0.c1 as c7, 
              ref_7.student_id2 as c8, 
              ref_7.student_id2 as c9
            from 
              students as ref_7
            where (EXISTS (
                select  
                    subq_0.c1 as c0, 
                    ref_7.student_id3 as c1, 
                    ref_8.student_id4 as c2, 
                    subq_0.c4 as c3, 
                    ref_7.student_id3 as c4, 
                    (select student_id2 from students)
                       as c5, 
                    ref_8.student_id4 as c6, 
                    99 as c7, 
                    ref_7.student_id3 as c8, 
                    subq_0.c1 as c9
                  from 
                    students3 as ref_8
                  where (((1<>1)) 
                      and (ref_7.student_id <>
-- 1069755936
 94)) 
                    or ((select student_id from students)
                         |
-- 378469911
 ref_8.ttt))) 
              or ((ref_7.student_id is NULL) 
                or (((1<>1)) 
                  and (EXISTS (
                    select  
                        subq_0.c4 as c0, 
                        ref_9.student_id as c1, 
                        ref_9.student_id2 as c2, 
                        ref_7.student_id as c3, 
                        ref_7.student_id3 as c4, 
                        subq_0.c1 as c5, 
                        ref_9.student_id3 as c6, 
                        subq_0.c1 as c7, 
                        ref_7.student_id2 as c8, 
                        ref_7.student_id3 as c9, 
                        subq_0.c0 as c10, 
                        subq_0.c2 as c11, 
                        ref_7.student_id3 as c12, 
                        subq_0.c1 as c13, 
                        ref_7.student_id as c14
                      from 
                        students as ref_9
                      where ref_7.student_id3 is not NULL))))) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ) as c5
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_4.xxxxxxxx as c1, 
        coalesce(ref_0.student_id4,
          ref_2.student_id) as c2, 
        30 as c3, 
        ref_3.xxxxxxxx as c4
      from 
        students3 as ref_0
              inner join students as ref_1
              on ((1<>1))
            inner join students as ref_2
              left join students3 as ref_3
                right join students3 as ref_4
                on ((92 ||
-- 1464415775
 ref_4.student_id4) 
                    and ((ref_3.xxxxxxxx is not NULL) 
                      and (ref_4.xxxxxxxx <=
-- 1665947468
 ref_3.ttt)))
              on (ref_2.student_id is NULL)
            on ((ref_3.xxxxxxxx %
-- 511702305
 ref_4.ttt) 
                and ((select xxxxxxxx from students3)
                     AND
-- 1387036159
 ref_3.xxxxxxxx))
          inner join students as ref_5
            right join students as ref_6
            on (ref_5.student_id = ref_6.student_id )
          on (ref_5.student_id2 is NULL)
      where ref_4.ttt AND
-- 1679895436
 ref_3.xxxxxxxx) as subq_0
where (VALUES
-- 146266066
(
      subq_0.c1) !=
-- 336465782
 case when (subq_0.c2 &&
-- 1610120709
 subq_0.c1) 
        or (subq_0.c4 >
-- 1737518944
 subq_0.c4) then case when (1=1) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when (1=1) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ) 
  and (case when EXISTS (
        select  
            subq_0.c2 as c0
          from 
            students3 as ref_10
          where (1<>1)) then case when subq_0.c1 XOR
-- 410228794
 null then DAY
-- 1457880381
(
          (select ttt from students3)
            ) else DAY
-- 1457880381
(
          (select ttt from students3)
            ) end
         else case when subq_0.c1 XOR
-- 410228794
 null then DAY
-- 1457880381
(
          (select ttt from students3)
            ) else DAY
-- 1457880381
(
          (select ttt from students3)
            ) end
         end
       ||
-- 703550253
 subq_0.c4)