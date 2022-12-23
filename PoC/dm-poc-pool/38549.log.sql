WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_0.c2 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c2 as c5, 
    cast(nullif(subq_0.c3,
      subq_0.c3) as DOUBLE) as c6, 
    subq_0.c1 as c7, 
    subq_0.c2 as c8, 
    subq_0.c0 as c9, 
    subq_0.c2 as c10, 
    subq_0.c0 as c11
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_0.student_id2 as c2, 
                  ref_0.student_id as c3
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 455742194
 cast(null as TEXT)) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where ref_0.student_id <=
-- 1934660571
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_3.student_id2 as c0, 
        ref_2.student_id2 as c1, 
        ref_2.student_id as c2, 
        ref_2.student_id as c3, 
        SPACE
-- 1830715463
(
          cast(subq_0.c2 as DOUBLE)) as c4, 
        42 as c5, 
        (select student_id2 from students)
           as c6, 
        ref_3.student_id as c7
      from 
        students as ref_2
          right join students as ref_3
          on (ref_3.student_id is not NULL)
      where subq_0.c2 <
-- 1314362116
 case when ref_3.student_id is NULL then subq_0.c2 else subq_0.c2 end
          )), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    ref_8.student_id as c1, 
    (select student_id from students)
       as c2, 
    ref_8.student_id2 as c3, 
    ref_8.student_id as c4, 
    ref_8.student_id as c5, 
    ref_8.student_id as c6, 
    ref_8.student_id2 as c7, 
    subq_1.c1 as c8, 
    subq_1.c1 as c9, 
    ref_8.student_id2 as c10, 
    subq_1.c0 as c11, 
    ref_8.student_id2 as c12, 
    ref_8.student_id2 as c13, 
    ref_8.student_id as c14, 
    ExtractValue
-- 1111644724
(
      cast(ref_8.student_id as DOUBLE),
      cast(subq_1.c0 as TEXT)) as c15, 
    subq_1.c0 as c16
  from 
    (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id as c1
          from 
            students as ref_4
          where EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_5.student_id2 as c1, 
                ref_6.student_id as c2, 
                ref_6.student_id as c3, 
                ref_5.student_id as c4, 
                ref_6.student_id as c5
              from 
                students as ref_5
                  inner join students as ref_6
                  on (EXISTS (
                      select  
                          ref_7.student_id2 as c0, 
                          ref_5.student_id2 as c1, 
                          ref_7.student_id as c2, 
                          ref_5.student_id2 as c3, 
                          ref_4.student_id2 as c4, 
                          ref_5.student_id2 as c5, 
                          ref_5.student_id as c6, 
                          ref_4.student_id2 as c7, 
                          ref_6.student_id as c8, 
                          87 as c9, 
                          ref_5.student_id2 as c10, 
                          ref_5.student_id as c11, 
                          ref_7.student_id as c12, 
                          (select student_id2 from students)
                             as c13, 
                          ref_5.student_id as c14, 
                          ref_4.student_id2 as c15, 
                          ref_6.student_id2 as c16, 
                          ref_6.student_id as c17, 
                          ref_5.student_id2 as c18, 
                          ref_5.student_id as c19, 
                          ref_7.student_id2 as c20
                        from 
                          students as ref_7
                        where ref_7.student_id2 LIKE
-- 1492607431
 ref_4.student_id2))
              where (((ref_6.student_id MOD
-- 1010952254
 ref_4.student_id) 
                    and (ref_5.student_id2 is NULL)) 
                  or ((1<>1))) 
                or (cast(null as DOUBLE) ==
-- 564065236
 ref_6.student_id))) as subq_1
      inner join students as ref_8
      on (subq_1.c1 is not NULL)
  where ref_8.student_id <
-- 1314362116
 subq_1.c1)
select  
    subq_2.c0 as c0, 
    subq_2.c1 as c1, 
    (select student_id from students)
       as c2, 
    subq_2.c1 as c3, 
    subq_2.c0 as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6
  from 
    (select  
          ref_9.c1 as c0, 
          ref_10.c4 as c1
        from 
          jennifer_0 as ref_9
            left join jennifer_0 as ref_10
            on (ref_10.c2 ==
-- 564065236
 ref_10.c6)
        where ref_9.c9 LIKE
-- 1492607431
 ref_10.c4) as subq_2
  where (cast(nullif(case when (select student_id from students)
               <
-- 1314362116
 (select student_id from students)
               then cast(null as DOUBLE) else cast(null as DOUBLE) end
          ,
        cast(null as DOUBLE)) as DOUBLE) >=
-- 1044912108
 cast(null as DOUBLE)) 
    or ((1<>1))
