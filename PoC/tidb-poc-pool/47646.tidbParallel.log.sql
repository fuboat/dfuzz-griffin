select  
  subq_1.c0 as c0, 
  99 as c1, 
  subq_1.c0 as c2, 
  ref_5.student_id4 as c3, 
  subq_0.c2 as c4, 
  subq_0.c10 as c5, 
  subq_0.c10 as c6, 
  ref_5.xxxxxxxx as c7
from 
  (select  
          ref_3.ttt as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id3 as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id2 as c4, 
          ref_2.student_id3 as c5, 
          ref_2.student_id as c6, 
          ref_2.student_id as c7, 
          (select student_id4 from students3)
             as c8, 
          ref_1.student_id2 as c9, 
          ref_0.student_id3 as c10, 
          ref_3.xxxxxxxx as c11, 
          ref_0.student_id as c12, 
          (select xxxxxxxx from students3)
             as c13, 
          ref_0.student_id2 as c14, 
          ref_1.student_id2 as c15, 
          ref_0.student_id2 as c16, 
          12 as c17, 
          ref_3.student_id4 as c18, 
          ref_2.student_id as c19, 
          ref_1.student_id3 as c20
        from 
          students as ref_0
              left join students as ref_1
                inner join students as ref_2
                on (ref_1.student_id2 = ref_2.student_id )
              on ((ref_1.student_id3 !=
-- 647722663
 (select xxxxxxxx from students3)
                      ) 
                  or (ref_1.student_id3 OR
-- 630466327
 ref_2.student_id3))
            inner join students3 as ref_3
            on ((select ttt from students3)
                   *
-- 1630692812
 ref_3.ttt)
        where ref_3.xxxxxxxx !=
-- 374967600
 ref_1.student_id3) as subq_0
    right join students as ref_4
        right join students3 as ref_5
        on (ref_5.xxxxxxxx <
-- 338872657
 ref_5.xxxxxxxx)
      left join (select  
            ref_6.student_id4 as c0
          from 
            students3 as ref_6
          where (EXISTS (
              select  
                  ref_6.student_id4 as c0, 
                  ref_7.student_id as c1, 
                  ref_7.student_id3 as c2, 
                  ref_6.ttt as c3, 
                  (select student_id from students)
                     as c4, 
                  ref_6.ttt as c5, 
                  ref_6.ttt as c6
                from 
                  students as ref_7
                where ref_6.ttt OR
-- 111343390
 ref_7.student_id)) 
            or (ref_6.xxxxxxxx ||
-- 788415147
 (select student_id from students)
                )) as subq_1
      on (ref_5.xxxxxxxx <
-- 338872657
 ref_5.xxxxxxxx)
    on (subq_0.c11 OR
-- 1305369615
 ref_5.ttt)
where (ref_5.ttt is not NULL) 
  and (VALUES
-- 952011763
(
      ref_5.ttt) >
-- 393352512
 subq_0.c13)