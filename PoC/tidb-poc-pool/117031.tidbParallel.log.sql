WITH 
jennifer_0 AS (select  
    ref_1.ttt as c0, 
    ADDTIME
-- 356684278
(
      ref_0.xxxxxxxx,
      ref_0.student_id4) as c1, 
    coalesce(ref_2.student_id4,
      ref_3.student_id) as c2, 
    ref_2.xxxxxxxx as c3, 
    ref_4.student_id2 as c4
  from 
    students3 as ref_0
          left join students3 as ref_1
          on (ref_1.student_id4 LIKE
-- 136495343
 ref_1.xxxxxxxx)
        right join students3 as ref_2
          inner join students as ref_3
          on (ref_2.student_id4 = ref_3.student_id )
        on ((select xxxxxxxx from students3)
               &
-- 1984210012
 ref_0.ttt)
      right join students as ref_4
      on ((1<>1))
  where ref_1.student_id4 ||
-- 76593093
 ref_4.student_id2), 

jennifer_1 AS (select  
    ref_5.student_id3 as c0, 
    subq_0.c2 as c1, 
    ref_6.student_id as c2
  from 
    students as ref_5
            left join students as ref_6
            on (ref_5.student_id3 = ref_6.student_id )
          inner join students as ref_7
          on (null >
-- 1197352298
 (select xxxxxxxx from students3)
                )
        inner join (select  
              ref_8.student_id2 as c0, 
              ref_10.xxxxxxxx as c1, 
              ref_8.student_id as c2, 
              ref_10.student_id4 as c3, 
              ref_10.student_id4 as c4, 
              ref_9.student_id4 as c5, 
              ref_9.ttt as c6
            from 
              students as ref_8
                  right join students3 as ref_9
                  on ((ref_9.ttt is not NULL) 
                      and (ref_9.xxxxxxxx &&
-- 327254586
 55))
                right join students3 as ref_10
                on (ref_8.student_id2 = ref_10.student_id4 )
            where ref_8.student_id /
-- 1605908235
 ref_8.student_id2) as subq_0
        on ((select ttt from students3)
               >=
-- 213801961
 subq_0.c6)
      inner join students as ref_11
      on (((select student_id from students)
               <>
-- 1943327684
 subq_0.c1) 
          or ((subq_0.c6 >=
-- 213801961
 null) 
            and ((subq_0.c1 <
-- 1529195746
 subq_0.c1) 
              and (subq_0.c6 *
-- 2077486715
 subq_0.c1))))
  where subq_0.c6 *
-- 515530019
 subq_0.c3)
select  
    ref_13.student_id as c0, 
    case when ref_12.student_id4 is not NULL then ref_13.student_id3 else ref_13.student_id3 end
       as c1, 
    ref_12.ttt as c2, 
    ref_13.student_id3 as c3, 
    nullif(ref_13.student_id3,
      ref_12.student_id4) as c4
  from 
    students3 as ref_12
      right join students as ref_13
      on (ref_12.xxxxxxxx %
-- 1632621729
 ref_12.xxxxxxxx)
  where VALUES
-- 332682669
(
      ref_12.student_id4) <
-- 1529195746
 ref_12.xxxxxxxx
