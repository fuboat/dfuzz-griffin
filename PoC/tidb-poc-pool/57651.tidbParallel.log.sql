select  
  subq_1.c6 as c0, 
  subq_1.c10 as c1, 
  subq_1.c7 as c2, 
  88 as c3, 
  subq_1.c12 as c4, 
  subq_1.c0 as c5
from 
  (select  
        ref_5.student_id4 as c0, 
        ref_1.ttt as c1, 
        ref_4.xxxxxxxx as c2, 
        ref_0.student_id2 as c3, 
        ref_3.student_id as c4, 
        ref_0.student_id3 as c5, 
        ref_5.ttt as c6, 
        ref_3.student_id2 as c7, 
        ref_3.student_id2 as c8, 
        ref_3.student_id3 as c9, 
        VALUES
-- 698778155
(
          ref_2.xxxxxxxx) as c10, 
        ref_0.student_id3 as c11, 
        subq_0.c5 as c12, 
        (select student_id3 from students)
           as c13
      from 
        students as ref_0
              inner join students3 as ref_1
                  right join students3 as ref_2
                  on (ref_2.ttt XOR
-- 2082150100
 ref_1.ttt)
                left join students as ref_3
                on ((1<>1))
              on (ref_3.student_id2 is NULL)
            left join students3 as ref_4
              left join students3 as ref_5
              on (ref_4.xxxxxxxx <>
-- 716909182
 ref_4.ttt)
            on (ref_1.ttt = ref_4.ttt )
          inner join (select  
                (select student_id3 from students)
                   as c0, 
                ref_7.student_id2 as c1, 
                ref_6.xxxxxxxx as c2, 
                ref_7.student_id3 as c3, 
                ref_6.student_id4 as c4, 
                ref_6.ttt as c5, 
                ref_7.student_id3 as c6, 
                ref_7.student_id3 as c7, 
                ref_7.student_id3 as c8, 
                ref_7.student_id as c9, 
                (select student_id3 from students)
                   as c10
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (ref_7.student_id >=
-- 718004486
 ref_6.ttt)
              where ref_6.xxxxxxxx <
-- 1990268425
 ref_7.student_id) as subq_0
          on ((ref_2.xxxxxxxx >=
-- 532934577
 ref_2.xxxxxxxx) 
              and (ref_1.ttt *
-- 98666793
 ref_2.xxxxxxxx))
      where case when (ref_3.student_id3 is not NULL) 
            and ((1=1)) then ref_1.ttt else ref_1.ttt end
           *
-- 2120757938
 subq_0.c5) as subq_1
where subq_1.c10 ||
-- 1301752615
 subq_1.c12