select  
  subq_1.c4 as c0, 
  subq_3.c1 as c1, 
  case when subq_0.c1 AND
-- 1679895436
 case when (subq_0.c0 ||
-- 524133589
 ref_4.ttt) 
          or ((select student_id from students)
               OR
-- 1281830857
 subq_1.c2) then subq_0.c3 else subq_0.c3 end
         then subq_1.c5 else subq_1.c5 end
     as c2, 
  subq_2.c1 as c3, 
  subq_1.c1 as c4, 
  ref_7.student_id3 as c5, 
  case when ref_7.student_id3 AND
-- 425245975
 subq_0.c1 then subq_3.c0 else subq_3.c0 end
     as c6, 
  case when subq_1.c5 ^
-- 1280631491
 ref_7.student_id2 then subq_3.c0 else subq_3.c0 end
     as c7, 
  ref_7.student_id as c8, 
  ref_4.xxxxxxxx as c9, 
  subq_1.c1 as c10, 
  subq_0.c8 as c11, 
  nullif(STRCMP
-- 1716462158
(
      subq_1.c4,
      subq_1.c0),
    COALESCE
-- 1514620094
(
      ref_7.student_id,
      subq_0.c9)) as c12
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_0.student_id4 as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.student_id4 as c4, 
            ref_0.ttt as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.ttt as c7, 
            ref_0.ttt as c8, 
            ref_0.ttt as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_0.xxxxxxxx as c11, 
            ref_0.xxxxxxxx as c12
          from 
            students3 as ref_0
          where ref_0.ttt =
-- 625032172
 (select ttt from students3)
              ) as subq_0
      right join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.ttt as c1, 
            ref_1.student_id4 as c2, 
            (select xxxxxxxx from students3)
               as c3, 
            94 as c4, 
            ref_1.xxxxxxxx as c5
          from 
            students3 as ref_1
          where (select student_id4 from students3)
               %
-- 184803526
 ref_1.student_id4) as subq_1
      on (subq_0.c12 /
-- 1987231011
 subq_0.c8)
    left join (select  
              95 as c0, 
              ref_2.xxxxxxxx as c1
            from 
              students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
            where ref_2.ttt *
-- 1120048829
 ref_2.student_id4) as subq_2
        inner join students3 as ref_4
        on ((1<>1))
      right join (select  
              ref_5.student_id as c0, 
              ref_5.student_id3 as c1
            from 
              students as ref_5
            where EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_5.student_id2 as c1, 
                  ref_5.student_id2 as c2, 
                  7 as c3
                from 
                  students3 as ref_6
                where ref_5.student_id is NULL)) as subq_3
        left join students as ref_7
        on (ref_7.student_id2 is NULL)
      on (ref_4.student_id4 = ref_7.student_id )
    on (ref_7.student_id3 LIKE
-- 860516127
 (select student_id from students)
          )
where subq_1.c4 %
-- 749241873
 VALUES
-- 782630773
(
    subq_0.c7)