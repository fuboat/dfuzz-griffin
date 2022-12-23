WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
            right join students as ref_1
                inner join students as ref_2
                on (ref_2.student_id !=
-- 1189223059
 ref_1.student_id)
              inner join students as ref_3
              on ((1=1))
            on (ref_3.student_id <>
-- 1988699027
 ref_1.student_id)
        where ref_2.student_id2 LIKE
-- 1873193468
 cast(null as TEXT)) as subq_0
  where subq_0.c0 is not NULL), 

jennifer_1 AS (select  
    subq_1.c10 as c0, 
    case when subq_1.c8 MOD
-- 475697057
 subq_1.c1 then cast(coalesce(subq_1.c0,
        subq_1.c9) as DOUBLE) else cast(coalesce(subq_1.c0,
        subq_1.c9) as DOUBLE) end
       as c1, 
    subq_1.c9 as c2, 
    subq_1.c9 as c3
  from 
    (select  
          ref_4.student_id as c0, 
          case when EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_5.student_id2 as c1, 
                  42 as c2, 
                  ref_4.student_id2 as c3
                from 
                  students as ref_5
                where ref_4.student_id2 LIKE
-- 1268601315
 ref_5.student_id) then ref_4.student_id else ref_4.student_id end
             as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id2 as c3, 
          case when (1=1) then ref_4.student_id2 else ref_4.student_id2 end
             as c4, 
          ref_4.student_id as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id2 as c7, 
          ref_4.student_id as c8, 
          ref_4.student_id as c9, 
          ref_4.student_id as c10, 
          ref_4.student_id2 as c11, 
          37 as c12
        from 
          students as ref_4
        where (ref_4.student_id LIKE
-- 1786266877
 ref_4.student_id) 
          and (ref_4.student_id =
-- 233706126
 ref_4.student_id)) as subq_1
  where subq_1.c11 LIKE
-- 1268601315
 subq_1.c1), 

jennifer_2 AS (select  
    subq_3.c0 as c0
  from 
    (select  
          subq_2.c7 as c0, 
          (select student_id2 from students)
             as c1, 
          subq_2.c9 as c2, 
          subq_2.c4 as c3
        from 
          (select  
                83 as c0, 
                ref_6.student_id2 as c1, 
                ref_6.student_id as c2, 
                ref_6.student_id2 as c3, 
                ref_6.student_id2 as c4, 
                ref_6.student_id as c5, 
                35 as c6, 
                ref_6.student_id2 as c7, 
                ref_6.student_id as c8, 
                ref_6.student_id as c9, 
                ref_6.student_id as c10, 
                ref_6.student_id2 as c11, 
                ref_6.student_id2 as c12, 
                ref_6.student_id as c13, 
                ref_6.student_id2 as c14
              from 
                students as ref_6
              where (ref_6.student_id ==
-- 533593589
 (select student_id from students)
                    ) 
                and (ref_6.student_id is NULL)) as subq_2
        where subq_2.c9 is not NULL) as subq_3
  where subq_3.c1 is not NULL)
select  
    subq_6.c8 as c0, 
    subq_5.c8 as c1, 
    ref_14.c2 as c2, 
    subq_6.c10 as c3, 
    10 as c4, 
    subq_4.c0 as c5, 
    subq_6.c2 as c6, 
    88 as c7, 
    ref_14.c0 as c8
  from 
    (select  
            ref_7.c1 as c0, 
            ref_7.c0 as c1, 
            ref_9.c0 as c2, 
            ref_9.c0 as c3, 
            ref_8.c0 as c4
          from 
            jennifer_0 as ref_7
                inner join jennifer_0 as ref_8
                on ((ref_8.c1 is not NULL) 
                    or ((select student_id from students)
                         LIKE
-- 556621710
 ref_7.c0))
              left join jennifer_2 as ref_9
              on (ref_9.c0 LIKE
-- 1873193468
 (select student_id2 from students)
                    )
          where cast(null as TEXT) LIKE
-- 1268601315
 (select student_id from students)
              ) as subq_4
      inner join (select  
                ref_10.c1 as c0, 
                ref_10.c0 as c1, 
                ref_10.c1 as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_10.c0 as c4, 
                ref_10.c1 as c5, 
                ref_10.c0 as c6, 
                ref_10.c0 as c7, 
                ref_10.c0 as c8
              from 
                jennifer_0 as ref_10
              where EXISTS (
                select  
                    ref_10.c0 as c0
                  from 
                    jennifer_0 as ref_11
                  where ((select student_id from students)
                         >
-- 90564922
 (select student_id from students)
                        ) 
                    and ((1<>1)))) as subq_5
          left join jennifer_0 as ref_12
          on ((select student_id from students)
                 MOD
-- 475697057
 (select student_id from students)
                )
        right join (select  
                ref_13.c2 as c0, 
                ref_13.c2 as c1, 
                ref_13.c3 as c2, 
                ref_13.c0 as c3, 
                (select student_id from students)
                   as c4, 
                ref_13.c2 as c5, 
                ref_13.c3 as c6, 
                ref_13.c2 as c7, 
                ref_13.c2 as c8, 
                ref_13.c0 as c9, 
                ref_13.c0 as c10, 
                ref_13.c3 as c11
              from 
                jennifer_1 as ref_13
              where cast(null as TEXT) LIKE
-- 1873193468
 cast(null as TEXT)) as subq_6
          left join jennifer_1 as ref_14
          on (subq_6.c9 is not NULL)
        on (((1=1)) 
            or (ref_14.c0 =
-- 233706126
 subq_6.c2))
      on ((subq_6.c3 =
-- 233706126
 subq_6.c0) 
          or (((subq_6.c8 <=
-- 487602186
 ref_14.c0) 
              or ((select student_id2 from students)
                   LIKE
-- 1268601315
 (select student_id from students)
                  )) 
            or (subq_6.c2 ==
-- 533593589
 subq_6.c5)))
  where ((1=1)) 
    or (subq_5.c0 LIKE
-- 1873193468
 subq_5.c4)
