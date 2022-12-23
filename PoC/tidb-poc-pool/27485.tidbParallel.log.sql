select  
  subq_1.c0 as c0
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_3.student_id as c1
        from 
          students as ref_0
            inner join students as ref_1
              right join students3 as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id4 AND
-- 698498295
 ref_2.student_id4)
                right join students3 as ref_4
                on (ref_3.student_id3 >=
-- 712838100
 ref_4.ttt)
              on ((ref_4.student_id4 XOR
-- 1084258597
 ref_4.ttt) 
                  and (ref_2.ttt &&
-- 1075762849
 ref_2.ttt))
            on (ref_3.student_id =
-- 621795933
 ref_2.xxxxxxxx)
        where ref_2.ttt AND
-- 822335302
 ref_2.ttt) as subq_0
    inner join (select  
          ref_10.xxxxxxxx as c0
        from 
          students as ref_5
              inner join students as ref_6
              on (ref_5.student_id3 =
-- 249322792
 ref_5.student_id)
            inner join students as ref_7
              inner join students3 as ref_8
                left join students as ref_9
                  inner join students3 as ref_10
                  on ((select student_id4 from students3)
                         >=
-- 532934577
 (select student_id from students)
                        )
                on (77 &&
-- 1140551921
 ref_9.student_id2)
              on ((null OR
-- 1320295809
 ref_8.xxxxxxxx) 
                  or (ref_8.student_id4 <=
-- 1721446521
 ref_7.student_id3))
            on (ref_5.student_id = ref_7.student_id )
        where ref_8.xxxxxxxx >
-- 718004486
 ref_10.xxxxxxxx) as subq_1
    on (subq_0.c0 <=
-- 772717349
 VALUES
-- 875201564
(
          subq_0.c0))
where (case when (1<>1) then subq_1.c0 else subq_1.c0 end
       is NULL) 
  and (EXISTS (
    select  
        subq_0.c0 as c0, 
        case when null <>
-- 2014020105
 (select ttt from students3)
               then ref_11.student_id else ref_11.student_id end
           as c1, 
        (select student_id from students)
           as c2, 
        subq_0.c1 as c3, 
        subq_1.c0 as c4, 
        subq_0.c1 as c5, 
        ref_11.student_id2 as c6, 
        subq_1.c0 as c7, 
        subq_1.c0 as c8, 
        24 as c9, 
        subq_0.c1 as c10, 
        (select ttt from students3)
           as c11, 
        subq_1.c0 as c12, 
        subq_1.c0 as c13, 
        ref_11.student_id2 as c14, 
        length
-- 150997450
(
          null) as c15
      from 
        students as ref_11
      where (subq_1.c0 is not NULL) 
        or (null LIKE
-- 1712266541
 subq_1.c0)))