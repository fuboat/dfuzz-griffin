select  
  case when (select ttt from students3)
         ^
-- 1989753853
 case when (subq_1.c1 !=
-- 1767261420
 subq_1.c3) 
          or (EXISTS (
            select  
                subq_0.c1 as c0, 
                subq_0.c3 as c1, 
                subq_1.c4 as c2, 
                subq_1.c4 as c3, 
                subq_0.c0 as c4, 
                subq_1.c2 as c5, 
                subq_1.c1 as c6, 
                subq_1.c3 as c7, 
                ref_13.student_id4 as c8, 
                subq_0.c1 as c9
              from 
                students3 as ref_13
              where ref_13.ttt XOR
-- 287581221
 ref_13.xxxxxxxx)) then null else null end
         then subq_0.c1 else subq_0.c1 end
     as c0
from 
  (select  
          ref_1.student_id as c0, 
          ref_2.student_id4 as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_1.student_id3 as c3
        from 
          students3 as ref_0
              inner join students as ref_1
              on ((select student_id from students)
                     is NULL)
            inner join students3 as ref_2
              right join students as ref_3
                right join students as ref_4
                on ((1=1))
              on (ref_2.ttt AND
-- 641888835
 ref_2.xxxxxxxx)
            on (ref_1.student_id = ref_3.student_id )
        where ((ref_1.student_id3 is not NULL) 
            and (ref_1.student_id3 is not NULL)) 
          and (ref_2.ttt is NULL)) as subq_0
    inner join (select  
          ref_5.student_id2 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id2 as c2, 
          ref_8.xxxxxxxx as c3, 
          ref_10.student_id2 as c4
        from 
          students as ref_5
              left join students3 as ref_6
                inner join students as ref_7
                on (ref_6.student_id4 is NULL)
              on ((ref_6.xxxxxxxx &
-- 400889327
 ref_6.xxxxxxxx) 
                  and ((1=1)))
            inner join students3 as ref_8
                  inner join students3 as ref_9
                  on ((ref_8.ttt ^
-- 491944264
 ref_9.student_id4) 
                      or ((ref_8.student_id4 MOD
-- 630466327
 ref_8.xxxxxxxx) 
                        and (ref_8.ttt *
-- 1217476218
 ref_9.student_id4)))
                left join students as ref_10
                on (ref_8.xxxxxxxx ^
-- 1202304040
 ref_8.student_id4)
              left join students3 as ref_11
                right join students3 as ref_12
                on (ref_11.student_id4 = ref_12.student_id4 )
              on (ref_9.student_id4 XOR
-- 941883880
 ref_8.xxxxxxxx)
            on (ref_9.ttt =
-- 2110122439
 ref_12.student_id4)
        where ref_11.xxxxxxxx is NULL) as subq_1
    on (subq_0.c3 = subq_1.c0 )
where (subq_0.c2 XOR
-- 1201145489
 VALUES
-- 439322915
(
      subq_1.c3)) 
  and (subq_1.c2 /
-- 1635051986
 subq_1.c3)