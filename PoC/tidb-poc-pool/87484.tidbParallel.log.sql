WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1, 
    subq_0.c0 as c2, 
    subq_0.c2 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          ref_0.student_id4 as c0, 
          ref_1.student_id2 as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
            right join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
        where (1=1)) as subq_0
  where subq_0.c2 <>
-- 779978004
 subq_0.c1)
select  
    subq_1.c2 as c0, 
    subq_1.c2 as c1
  from 
    (select  
          ref_2.student_id4 as c0, 
          ref_2.ttt as c1, 
          ref_5.student_id2 as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_4.c1 as c4, 
          case when (ref_3.xxxxxxxx OR
-- 1590968698
 ref_2.ttt) 
              and (ref_3.ttt >=
-- 1144654214
 ref_4.c2) then ref_5.student_id2 else ref_5.student_id2 end
             as c5
        from 
          students3 as ref_2
              right join students3 as ref_3
                  left join jennifer_0 as ref_4
                  on (ref_3.ttt /
-- 1810892722
 (select ttt from students3)
                        )
                right join students as ref_5
                on (ref_3.xxxxxxxx is not NULL)
              on (ref_3.ttt |
-- 1477774827
 ref_3.ttt)
            inner join students as ref_6
            on ((ref_4.c0 LIKE
-- 2841954
 ref_3.xxxxxxxx) 
                or (ref_5.student_id3 =
-- 371616080
 ref_6.student_id3))
        where VALUES
-- 1485891025
(
            ref_2.ttt) OR
-- 196233429
 ref_3.xxxxxxxx) as subq_1
  where subq_1.c3 &
-- 1643283209
 subq_1.c1
