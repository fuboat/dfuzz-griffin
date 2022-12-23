select  
  ref_2.student_id4 as c0, 
  case when ref_2.xxxxxxxx >=
-- 1645911225
 ref_2.ttt then ref_4.student_id2 else ref_4.student_id2 end
     as c1, 
  ref_2.xxxxxxxx as c2, 
  ref_0.student_id as c3, 
  ref_0.student_id2 as c4, 
  ref_4.student_id3 as c5
from 
  students as ref_0
        inner join (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id as c2, 
                ref_1.student_id as c3
              from 
                students as ref_1
              where null %
-- 1675498940
 null) as subq_0
          right join students3 as ref_2
            right join students3 as ref_3
            on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
          on (subq_0.c3 &&
-- 1927647495
 ref_3.ttt)
        on (((ref_2.xxxxxxxx <>
-- 1470976763
 subq_0.c1) 
              and (ref_2.xxxxxxxx <
-- 1959367596
 ref_3.xxxxxxxx)) 
            and (ref_0.student_id MOD
-- 111343390
 ref_2.ttt))
      right join students as ref_4
      on (ref_2.student_id4 *
-- 139671172
 ref_0.student_id2)
    inner join (select  
          ref_5.student_id as c0, 
          36 as c1, 
          ref_6.student_id4 as c2
        from 
          students as ref_5
            left join students3 as ref_6
            on (57 is not NULL)
        where VALUES
-- 64143910
(
            ref_6.ttt) <>
-- 773273718
 ref_6.ttt) as subq_1
    on ((select xxxxxxxx from students3)
           LIKE
-- 990687681
 ref_2.student_id4)
where ref_3.ttt <>
-- 1498003476
 ref_3.xxxxxxxx