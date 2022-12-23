select  
  subq_1.c0 as c0, 
  LEAST
-- 301328204
(
    ref_7.ttt,
    ref_4.student_id) as c1, 
  ref_6.student_id as c2, 
  ref_4.student_id3 as c3, 
  coalesce(ref_6.student_id2,
    ref_6.student_id2) as c4, 
  subq_3.c0 as c5
from 
  (select  
          subq_0.c1 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2
        from 
          (select  
                ref_0.student_id as c0, 
                19 as c1
              from 
                students as ref_0
              where ref_0.student_id LIKE
-- 959881789
 null) as subq_0
        where case when (1<>1) then subq_0.c0 else subq_0.c0 end
             >=
-- 1691576879
 subq_0.c1) as subq_1
    right join (select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_2.student_id4 as c1, 
            (select xxxxxxxx from students3)
               as c2
          from 
            students3 as ref_1
              right join students3 as ref_2
                inner join students3 as ref_3
                on ((ref_2.xxxxxxxx =
-- 1475132824
 ref_3.ttt) 
                    and (ref_3.student_id4 >
-- 1144654214
 ref_3.xxxxxxxx))
              on (ref_1.student_id4 = ref_3.student_id4 )
          where ref_3.xxxxxxxx !=
-- 1597644449
 ref_3.xxxxxxxx) as subq_2
      left join students as ref_4
        inner join (select  
                ref_5.xxxxxxxx as c0, 
                ref_5.xxxxxxxx as c1
              from 
                students3 as ref_5
              where ref_5.xxxxxxxx is NULL) as subq_3
          inner join students as ref_6
            inner join students3 as ref_7
            on (ref_6.student_id2 is not NULL)
          on (EXISTS (
              select  
                  ref_8.student_id4 as c0, 
                  subq_3.c1 as c1, 
                  ref_7.ttt as c2, 
                  ref_8.ttt as c3, 
                  ref_6.student_id2 as c4
                from 
                  students3 as ref_8
                where ref_8.ttt XOR
-- 369511384
 ref_8.student_id4))
        on (ref_7.xxxxxxxx is not NULL)
      on ((ref_7.student_id4 is NULL) 
          or (ref_7.ttt =
-- 2093593453
 null))
    on ((select student_id from students)
           ||
-- 1690987322
 ref_7.xxxxxxxx)
where VALUES
-- 45161156
(
    subq_1.c0) /
-- 1724585303
 subq_3.c0