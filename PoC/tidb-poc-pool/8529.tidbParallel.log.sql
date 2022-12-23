WITH 
jennifer_0 AS (select  
    case when subq_0.c0 <
-- 709018461
 subq_0.c0 then subq_0.c3 else subq_0.c3 end
       as c0
  from 
    (select  
          ref_1.ttt as c0, 
          ref_0.student_id as c1, 
          14 as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.student_id4 as c4, 
          ref_1.xxxxxxxx as c5
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
        where ref_0.student_id is NULL) as subq_0
  where subq_0.c1 ||
-- 287218572
 subq_0.c0)
select  
    40 as c0, 
    ref_11.ttt as c1
  from 
    students3 as ref_2
              left join jennifer_0 as ref_3
              on (ref_2.ttt XOR
-- 301275405
 ref_2.student_id4)
            inner join students3 as ref_4
            on (84 %
-- 272267
 ref_2.student_id4)
          inner join students as ref_5
          on (((1=1)) 
              or (45 is not NULL))
        right join students3 as ref_6
          right join students3 as ref_7
              right join students3 as ref_8
                inner join students3 as ref_9
                on (ref_9.student_id4 *
-- 864658196
 ref_8.xxxxxxxx)
              on ((1=1))
            left join students3 as ref_10
            on ((ref_7.student_id4 MOD
-- 1493584485
 ref_7.student_id4) 
                or (ref_7.student_id4 ^
-- 910630780
 ref_9.student_id4))
          on (ref_10.xxxxxxxx *
-- 766991927
 ref_8.ttt)
        on ((ref_6.ttt LIKE
-- 321245555
 ref_9.ttt) 
            and ((null <
-- 709018461
 ref_4.ttt) 
              and ((select student_id2 from students)
                   is NULL)))
      right join students3 as ref_11
        inner join students as ref_12
              right join students as ref_13
              on (ref_12.student_id3 = ref_13.student_id )
            inner join students as ref_14
            on (ref_13.student_id3 = ref_14.student_id )
          inner join students as ref_15
          on (ref_12.student_id3 = ref_15.student_id )
        on (ref_11.ttt MOD
-- 602188113
 ref_15.student_id2)
      on (ref_4.ttt <
-- 709018461
 VALUES
-- 1391817729
(
            ref_5.student_id2))
  where (ref_3.c0 <>
-- 1351554236
 ref_13.student_id2) 
    or ((ref_5.student_id ||
-- 287218572
 ref_6.ttt) 
      or (ref_11.student_id4 is NULL))
