WITH 
jennifer_0 AS (select  
    32 as c0, 
    subq_0.c6 as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c3 as c3, 
    subq_0.c4 as c4, 
    subq_0.c1 as c5, 
    (select student_id from students)
       as c6, 
    subq_0.c1 as c7
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when ((1=1)) 
              and (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_0.student_id as c1, 
                    ref_1.student_id2 as c2, 
                    ref_0.student_id as c3, 
                    ref_1.student_id as c4, 
                    ref_0.student_id as c5, 
                    ref_0.student_id2 as c6, 
                    ref_1.student_id2 as c7, 
                    ref_0.student_id as c8, 
                    ref_0.student_id as c9, 
                    ref_1.student_id as c10, 
                    ref_1.student_id as c11
                  from 
                    students as ref_1
                  where (((ref_0.student_id2 LIKE
-- 1492607431
 ref_0.student_id2) 
                        and ((ref_0.student_id2 LIKE
-- 1492607431
 ref_1.student_id2) 
                          and (ref_1.student_id LIKE
-- 455742194
 ref_1.student_id2))) 
                      and (ref_0.student_id MOD
-- 1010952254
 ref_1.student_id)) 
                    and ((ref_0.student_id LIKE
-- 1747095525
 cast(null as DOUBLE)) 
                      and ((ref_0.student_id ==
-- 564065236
 ref_0.student_id) 
                        or ((1=1)))))) then ref_0.student_id else ref_0.student_id end
             as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          29 as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
        where (EXISTS (
            select  
                ref_0.student_id2 as c0, 
                (select student_id from students)
                   as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id as c3, 
                (select student_id from students)
                   as c4, 
                ref_2.student_id as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id as c7, 
                ref_2.student_id as c8, 
                ref_2.student_id2 as c9, 
                ref_0.student_id as c10, 
                ref_2.student_id2 as c11, 
                ref_2.student_id as c12, 
                ref_0.student_id as c13, 
                ref_0.student_id2 as c14, 
                ref_0.student_id2 as c15, 
                ref_2.student_id as c16
              from 
                students as ref_2
              where ref_2.student_id <
-- 1314362116
 ref_2.student_id)) 
          and ((1=1))) as subq_0
  where ((1<>1)) 
    or ((case when (1=1) then subq_0.c1 else subq_0.c1 end
           !=
-- 2033922938
 subq_0.c1) 
      and (subq_0.c1 >=
-- 1044912108
 subq_0.c4))), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    case when (ref_3.student_id <>
-- 56555307
 ref_3.student_id) 
        and ((1<>1)) then 76 else 76 end
       as c1, 
    ref_3.student_id as c2, 
    ref_3.student_id2 as c3, 
    ref_3.student_id as c4, 
    ref_3.student_id as c5, 
    ref_3.student_id as c6, 
    ref_3.student_id2 as c7, 
    ref_3.student_id2 as c8
  from 
    students as ref_3
  where (ref_3.student_id =
-- 1574198309
 ref_3.student_id) 
    or ((1=1)))
select  
    ref_4.c4 as c0
  from 
    jennifer_0 as ref_4
            inner join jennifer_1 as ref_5
            on (((1=1)) 
                or (EXISTS (
                  select  
                      ref_6.c2 as c0, 
                      ref_5.c5 as c1, 
                      ref_5.c6 as c2, 
                      39 as c3, 
                      ref_6.c7 as c4, 
                      ref_6.c5 as c5, 
                      ref_5.c2 as c6, 
                      ref_6.c3 as c7, 
                      ref_6.c2 as c8, 
                      ref_5.c7 as c9, 
                      6 as c10
                    from 
                      jennifer_0 as ref_6
                    where (1<>1))))
          inner join students as ref_7
            inner join students as ref_8
            on (ref_8.student_id LIKE
-- 455742194
 ref_8.student_id2)
          on ((cast(null as DOUBLE) >
-- 1589029900
 ref_4.c4) 
              or ((1<>1)))
        inner join students as ref_9
        on (ref_8.student_id = ref_9.student_id )
      inner join (select  
            ref_10.c7 as c0, 
            ref_10.c5 as c1, 
            ref_10.c2 as c2, 
            ref_10.c5 as c3, 
            ref_10.c8 as c4, 
            ref_10.c3 as c5, 
            ref_10.c6 as c6, 
            ref_10.c3 as c7, 
            ref_10.c4 as c8, 
            ref_10.c3 as c9, 
            ref_10.c8 as c10, 
            ref_10.c7 as c11
          from 
            jennifer_1 as ref_10
          where ref_10.c5 !=
-- 2033922938
 ref_10.c4) as subq_1
      on (subq_1.c9 LIKE
-- 1066468643
 ref_4.c2)
  where case when (ref_5.c5 <=
-- 1934660571
 subq_1.c8) 
        and (ref_5.c6 LIKE
-- 1747095525
 (select student_id from students)
            ) then ref_4.c3 else ref_4.c3 end
       LIKE
-- 1066468643
 subq_1.c8
