select  
  character_length
-- 351508362
(
    subq_0.c7) as c0, 
  subq_1.c0 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_2.student_id as c5, 
          ref_0.student_id as c6, 
          ref_1.student_id as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_1.student_id3 as c10, 
          80 as c11, 
          ref_1.student_id as c12
        from 
          students as ref_0
              left join students as ref_1
              on (null /
-- 616589339
 21)
            left join students as ref_2
            on ((1<>1))
        where ref_1.student_id <
-- 160370627
 case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_3.student_id4 as c1, 
                  ref_2.student_id3 as c2, 
                  ref_2.student_id as c3, 
                  ref_2.student_id2 as c4, 
                  ref_1.student_id2 as c5, 
                  ref_1.student_id as c6, 
                  ref_0.student_id3 as c7, 
                  ref_1.student_id as c8
                from 
                  students3 as ref_3
                where ref_3.student_id4 is NULL) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as subq_0
    left join (select  
          ref_9.xxxxxxxx as c0
        from 
          students3 as ref_4
                right join students3 as ref_5
                on (ref_4.ttt = ref_5.ttt )
              left join students3 as ref_6
              on (ref_6.ttt &
-- 930369539
 ref_5.student_id4)
            right join students3 as ref_7
              inner join students as ref_8
                inner join students3 as ref_9
                on ((1<>1))
              on (ref_7.student_id4 %
-- 983262489
 ref_7.xxxxxxxx)
            on (ref_6.student_id4 = ref_8.student_id )
        where (select student_id from students)
             is not NULL) as subq_1
    on (subq_1.c0 <=
-- 1362332345
 subq_1.c0)
where subq_1.c0 MOD
-- 2058381670
 JSON_QUOTE
-- 1563037320
(
    case when null &
-- 125787401
 MAKEDATE
-- 1528322864
(
          subq_1.c0,
          subq_1.c0) then subq_1.c0 else subq_1.c0 end
      )