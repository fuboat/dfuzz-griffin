WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1, 
    71 as c2, 
    ref_0.student_id2 as c3
  from 
    students as ref_0
  where (ref_0.student_id2 <>
-- 332238283
 ref_0.student_id2) 
    and (((1<>1)) 
      or (ref_0.student_id is NULL))), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    case when subq_0.c0 !=
-- 1000372555
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c1, 
    subq_0.c3 as c2
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id as c2
                from 
                  students as ref_2
                where ((select student_id2 from students)
                       <
-- 415522325
 ref_2.student_id2) 
                  and (ref_1.student_id2 LIKE
-- 981914693
 69)) then ref_1.student_id2 else ref_1.student_id2 end
             as c3
        from 
          students as ref_1
        where ref_1.student_id2 >
-- 745598382
 ref_1.student_id2) as subq_0
  where (subq_0.c3 MOD
-- 1375179334
 67) 
    and (subq_0.c0 >
-- 745598382
 subq_0.c3))
select  
    cast(coalesce(ref_3.student_id,
      ref_4.student_id) as BLOB) as c0, 
    ref_7.c3 as c1
  from 
    students as ref_3
            inner join students as ref_4
            on (ref_3.student_id2 <>
-- 332238283
 ref_4.student_id2)
          inner join jennifer_0 as ref_5
          on (EXISTS (
              select  
                  54 as c0, 
                  ref_3.student_id as c1, 
                  ref_6.student_id2 as c2, 
                  ref_4.student_id2 as c3, 
                  ref_5.c3 as c4, 
                  (select student_id2 from students)
                     as c5, 
                  ref_4.student_id as c6
                from 
                  students as ref_6
                where ref_4.student_id2 <>
-- 332238283
 ref_4.student_id2))
        right join jennifer_0 as ref_7
          inner join students as ref_8
                inner join jennifer_1 as ref_9
                  left join jennifer_0 as ref_10
                  on ((((1=1)) 
                        or (EXISTS (
                          select  
                              ref_11.student_id2 as c0, 
                              ref_11.student_id as c1, 
                              ref_11.student_id2 as c2, 
                              ref_11.student_id as c3, 
                              ref_10.c2 as c4, 
                              ref_10.c3 as c5, 
                              ref_11.student_id2 as c6
                            from 
                              students as ref_11
                            where ref_9.c1 ==
-- 695466127
 ref_10.c2))) 
                      and (ref_10.c1 >=
-- 1143565421
 ref_9.c0))
                on (ref_8.student_id2 = ref_9.c0 )
              inner join jennifer_1 as ref_12
              on (ref_9.c2 = ref_12.c0 )
            inner join students as ref_13
            on (ref_8.student_id2 = ref_13.student_id2 )
          on (ref_7.c2 <
-- 415522325
 ref_9.c1)
        on ((ref_7.c0 is NULL) 
            or (((ref_9.c0 ==
-- 695466127
 2) 
                or ((1<>1))) 
              and ((ref_5.c1 !=
-- 1000372555
 ref_5.c1) 
                and ((1=1)))))
      right join (select  
            ref_14.student_id as c0
          from 
            students as ref_14
          where ref_14.student_id2 >
-- 745598382
 ref_14.student_id2) as subq_1
      on (((ref_4.student_id2 =
-- 1446648412
 (select student_id2 from students)
                ) 
            and (ref_7.c0 MOD
-- 1375179334
 ref_12.c1)) 
          or (ref_10.c0 ==
-- 695466127
 (select student_id2 from students)
              ))
  where ((1=1)) 
    or (ref_5.c2 !=
-- 1000372555
 ref_5.c1)
