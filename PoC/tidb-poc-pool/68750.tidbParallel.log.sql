select  
  (select student_id from students)
     as c0, 
  ref_4.student_id3 as c1, 
  subq_0.c2 as c2, 
  subq_1.c6 as c3, 
  ref_4.student_id3 as c4, 
  subq_1.c5 as c5, 
  ref_4.student_id2 as c6, 
  case when EXISTS (
      select  
          ref_8.student_id2 as c0
        from 
          students as ref_5
              right join students3 as ref_6
              on (subq_1.c5 MOD
-- 250374036
 subq_1.c4)
            left join students3 as ref_7
              right join students as ref_8
              on (ref_7.ttt >
-- 1484375282
 ref_4.student_id3)
            on ((ref_7.xxxxxxxx LIKE
-- 581348719
 ref_7.xxxxxxxx) 
                or (subq_1.c6 >=
-- 1066926180
 subq_1.c3))
        where subq_0.c0 ||
-- 1034422124
 subq_0.c1) then case when subq_1.c5 /
-- 1804854228
 (select ttt from students3)
           then ref_4.student_id3 else ref_4.student_id3 end
       else case when subq_1.c5 /
-- 1804854228
 (select ttt from students3)
           then ref_4.student_id3 else ref_4.student_id3 end
       end
     as c7, 
  (select student_id3 from students)
     as c8
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          (select ttt from students3)
             as c3
        from 
          students3 as ref_0
        where (EXISTS (
            select  
                ref_0.ttt as c0
              from 
                students3 as ref_1
              where ref_0.xxxxxxxx &
-- 583752421
 ref_1.xxxxxxxx)) 
          and (ref_0.ttt *
-- 948093345
 ref_0.student_id4)) as subq_0
    right join (select  
            ref_2.ttt as c0, 
            ref_2.student_id4 as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.ttt as c4, 
            ref_2.student_id4 as c5, 
            ref_2.ttt as c6, 
            ref_2.student_id4 as c7
          from 
            students3 as ref_2
          where ref_2.ttt is not NULL) as subq_1
      inner join students3 as ref_3
        left join students as ref_4
        on (ref_3.ttt >=
-- 1659045021
 ref_4.student_id3)
      on (subq_1.c3 ||
-- 1561610652
 ref_3.student_id4)
    on (subq_0.c0 = subq_1.c1 )
where (coalesce(subq_0.c3,
      (select ttt from students3)
        ) is not NULL) 
  and ((VALUES
-- 806465268
(
        ref_3.ttt) LIKE
-- 581348719
 subq_0.c2) 
    and (case when (1=1) then ref_3.student_id4 else ref_3.student_id4 end
         XOR
-- 1628048919
 subq_0.c2))