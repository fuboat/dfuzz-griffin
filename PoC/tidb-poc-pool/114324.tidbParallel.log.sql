WITH 
jennifer_0 AS (select  
    ref_3.student_id2 as c0, 
    ref_1.xxxxxxxx as c1, 
    ref_1.xxxxxxxx as c2, 
    ref_3.student_id2 as c3, 
    ref_0.student_id4 as c4, 
    ref_2.xxxxxxxx as c5, 
    ref_1.xxxxxxxx as c6, 
    ref_0.xxxxxxxx as c7, 
    ref_0.student_id4 as c8, 
    ref_1.student_id4 as c9, 
    52 as c10, 
    ref_0.ttt as c11
  from 
    students3 as ref_0
        right join students3 as ref_1
          inner join students3 as ref_2
          on (39 >=
-- 191983739
 ref_1.ttt)
        on ((1<>1))
      right join students as ref_3
      on (ref_3.student_id2 ^
-- 1473577823
 ref_0.ttt)
  where ref_1.xxxxxxxx <
-- 214552268
 ref_1.xxxxxxxx), 

jennifer_1 AS (select  
    ref_7.ttt as c0
  from 
    students3 as ref_4
      left join students as ref_5
        left join students3 as ref_6
              right join students3 as ref_7
              on (ref_7.ttt <=
-- 545839767
 ref_7.student_id4)
            inner join students3 as ref_8
              inner join students3 as ref_9
              on (ref_9.xxxxxxxx is not NULL)
            on (ref_7.student_id4 = ref_9.student_id4 )
          inner join students as ref_10
              inner join students as ref_11
                left join students as ref_12
                on ((select xxxxxxxx from students3)
                       <>
-- 1397128771
 ref_12.student_id2)
              on (null OR
-- 22438616
 (select ttt from students3)
                    )
            inner join students3 as ref_13
            on ((ref_13.ttt &
-- 297569780
 ref_13.xxxxxxxx) 
                or (44 <>
-- 48081041
 ref_13.xxxxxxxx))
          on ((ref_12.student_id3 =
-- 225359881
 ref_11.student_id) 
              or (ref_6.ttt <=
-- 545839767
 20))
        on ((1<>1))
      on (MICROSECOND
-- 2095258504
(
            ref_8.xxxxxxxx) is NULL)
  where ref_13.student_id4 is NULL)
select  
    subq_0.c10 as c0
  from 
    (select  
          ref_15.ttt as c0, 
          ref_14.c0 as c1, 
          ref_15.ttt as c2, 
          ref_15.ttt as c3, 
          ref_14.c0 as c4, 
          ref_16.student_id3 as c5, 
          82 as c6, 
          ref_16.student_id3 as c7, 
          18 as c8, 
          (select student_id from students)
             as c9, 
          ref_14.c0 as c10, 
          ref_15.ttt as c11, 
          ref_16.student_id as c12, 
          ref_17.c0 as c13, 
          ref_17.c0 as c14, 
          ref_15.student_id4 as c15, 
          ref_16.student_id as c16, 
          ref_15.student_id4 as c17, 
          ref_16.student_id as c18
        from 
          jennifer_1 as ref_14
              left join students3 as ref_15
                inner join students as ref_16
                on ((((ref_16.student_id2 ^
-- 1297200982
 ref_16.student_id2) 
                        or ((select student_id4 from students3)
                             ^
-- 1473577823
 ref_15.ttt)) 
                      and (((1<>1)) 
                        and (null >
-- 464395013
 ref_15.student_id4))) 
                    and (ref_15.xxxxxxxx MOD
-- 1896846813
 ref_15.xxxxxxxx))
              on (ref_14.c0 |
-- 1113131143
 ref_14.c0)
            inner join jennifer_1 as ref_17
            on ((select student_id from students)
                   is NULL)
        where VALUES
-- 1046316076
(
            ref_14.c0) !=
-- 1634051376
 ref_15.xxxxxxxx) as subq_0
  where subq_0.c12 is NULL
