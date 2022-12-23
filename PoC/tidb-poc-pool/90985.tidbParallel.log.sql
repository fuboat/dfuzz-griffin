select  
  subq_1.c1 as c0, 
  subq_2.c2 as c1, 
  subq_2.c5 as c2, 
  case when (subq_2.c2 ||
-- 1464415775
 HOUR
-- 574620392
(
          subq_0.c1)) 
      or (subq_0.c1 !=
-- 1365180540
 subq_0.c1) then subq_0.c0 else subq_0.c0 end
     as c3, 
  subq_0.c1 as c4
from 
  (select  
          (select student_id from students)
             as c0, 
          ref_1.student_id4 as c1
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.ttt = ref_1.ttt )
        where (ref_1.ttt OR
-- 1708302647
 (select ttt from students3)
              ) 
          or ((1<>1))) as subq_0
    left join (select  
            ref_6.student_id2 as c0, 
            ref_3.student_id as c1
          from 
            students as ref_2
                left join students as ref_3
                  left join students3 as ref_4
                  on (ref_4.xxxxxxxx MOD
-- 564325578
 ref_4.xxxxxxxx)
                on (ref_3.student_id3 <>
-- 1876855542
 ref_2.student_id2)
              inner join students as ref_5
                inner join students as ref_6
                on (ref_6.student_id2 is NULL)
              on (ref_4.ttt <>
-- 1967681095
 (select xxxxxxxx from students3)
                    )
          where EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                25 as c1
              from 
                students3 as ref_7
              where (null &
-- 1975960378
 ref_4.xxxxxxxx) 
                or ((select xxxxxxxx from students3)
                     is NULL))) as subq_1
      right join (select  
            ref_9.student_id3 as c0, 
            ref_9.student_id3 as c1, 
            ref_8.xxxxxxxx as c2, 
            ref_8.xxxxxxxx as c3, 
            ref_9.student_id3 as c4, 
            ref_9.student_id3 as c5, 
            ref_9.student_id as c6
          from 
            students3 as ref_8
              inner join students as ref_9
              on (ref_8.ttt !=
-- 1804289383
 ref_8.ttt)
          where ref_8.ttt is not NULL) as subq_2
      on (case when ((select ttt from students3)
                   %
-- 1125898167
 (select ttt from students3)
                  ) 
              and (EXISTS (
                select  
                    ref_10.student_id2 as c0, 
                    ref_10.student_id3 as c1, 
                    subq_2.c2 as c2, 
                    (select student_id3 from students)
                       as c3, 
                    subq_2.c0 as c4, 
                    ref_10.student_id as c5, 
                    subq_2.c1 as c6, 
                    subq_2.c3 as c7, 
                    subq_2.c4 as c8, 
                    ref_10.student_id as c9
                  from 
                    students as ref_10
                  where (1<>1))) then subq_2.c6 else subq_2.c6 end
             &&
-- 822890675
 subq_2.c3)
    on (case when subq_2.c5 is NULL then UNHEX
-- 198979245
(
            (select ttt from students3)
              ) else UNHEX
-- 198979245
(
            (select ttt from students3)
              ) end
           ||
-- 629593614
 subq_2.c4)
where subq_2.c1 %
-- 1973594324
 case when (1=1) then VALUES
-- 1675439379
(
      subq_2.c1) else VALUES
-- 1675439379
(
      subq_2.c1) end
    