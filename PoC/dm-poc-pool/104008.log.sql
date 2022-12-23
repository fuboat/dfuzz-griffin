WITH 
jennifer_0 AS (select  
    subq_1.c3 as c0, 
    subq_1.c2 as c1
  from 
    (select  
          subq_0.c1 as c0, 
          case when EXISTS (
              select  
                  subq_0.c5 as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 1145357080
 ref_1.student_id) then subq_0.c0 else subq_0.c0 end
             as c1, 
          subq_0.c8 as c2, 
          subq_0.c7 as c3, 
          subq_0.c6 as c4, 
          40 as c5, 
          subq_0.c0 as c6
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id as c7, 
                23 as c8
              from 
                students as ref_0
              where (select student_id from students)
                   !=
-- 987359759
 (select student_id from students)
                  ) as subq_0
        where subq_0.c5 !=
-- 987359759
 subq_0.c7) as subq_1
  where EXISTS (
    select  
        subq_1.c4 as c0, 
        subq_1.c6 as c1, 
        subq_2.c6 as c2, 
        subq_1.c2 as c3, 
        subq_1.c4 as c4, 
        subq_1.c3 as c5, 
        subq_1.c2 as c6, 
        subq_1.c3 as c7
      from 
        (select  
              ref_2.student_id as c0, 
              ref_2.student_id as c1, 
              ref_2.student_id as c2, 
              ref_2.student_id as c3, 
              subq_1.c0 as c4, 
              subq_1.c1 as c5, 
              subq_1.c2 as c6, 
              subq_1.c0 as c7, 
              subq_1.c5 as c8
            from 
              students as ref_2
            where subq_1.c3 !=
-- 987359759
 subq_1.c3) as subq_2
      where EXISTS (
        select  
            ref_3.student_id as c0, 
            subq_1.c1 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id as c3, 
            subq_2.c1 as c4, 
            subq_2.c4 as c5, 
            ref_4.student_id as c6, 
            ref_3.student_id as c7, 
            subq_2.c1 as c8, 
            ref_3.student_id as c9, 
            ref_3.student_id as c10, 
            subq_2.c2 as c11, 
            subq_1.c1 as c12, 
            ref_4.student_id as c13, 
            ref_3.student_id as c14, 
            subq_2.c4 as c15, 
            subq_1.c6 as c16, 
            ref_4.student_id as c17, 
            ref_3.student_id as c18, 
            subq_2.c8 as c19, 
            subq_1.c3 as c20, 
            subq_2.c2 as c21, 
            (select student_id from students)
               as c22, 
            ref_4.student_id as c23, 
            ref_4.student_id as c24, 
            ref_4.student_id as c25, 
            subq_2.c4 as c26, 
            ref_3.student_id as c27, 
            subq_2.c1 as c28, 
            ref_3.student_id as c29, 
            subq_2.c5 as c30
          from 
            students as ref_3
              inner join students as ref_4
              on (subq_2.c0 =
-- 353828929
 subq_1.c0)
          where subq_1.c0 >
-- 1604507192
 subq_2.c4)))
select  
    ref_12.student_id as c0
  from 
    (select  
            ref_6.student_id as c0, 
            ref_6.student_id as c1, 
            ref_5.c1 as c2, 
            ref_5.c0 as c3, 
            ref_6.student_id as c4, 
            ref_6.student_id as c5, 
            ref_6.student_id as c6, 
            ref_6.student_id as c7, 
            31 as c8, 
            ref_6.student_id as c9, 
            ref_5.c0 as c10, 
            ref_6.student_id as c11, 
            ref_5.c0 as c12, 
            ref_5.c0 as c13
          from 
            jennifer_0 as ref_5
              left join students as ref_6
              on (EXISTS (
                  select  
                      ref_5.c0 as c0
                    from 
                      jennifer_0 as ref_7
                    where EXISTS (
                      select  
                          ref_5.c0 as c0, 
                          ref_7.c1 as c1, 
                          ref_7.c0 as c2, 
                          ref_5.c1 as c3, 
                          39 as c4, 
                          ref_8.student_id as c5, 
                          ref_5.c0 as c6, 
                          ref_6.student_id as c7
                        from 
                          students as ref_8
                        where ref_7.c0 ==
-- 427204319
 ref_8.student_id)))
          where (1<>1)) as subq_3
      right join students as ref_9
              inner join students as ref_10
              on ((1=1))
            left join students as ref_11
              inner join students as ref_12
              on (EXISTS (
                  select  
                      ref_11.student_id as c0, 
                      (select student_id from students)
                         as c1, 
                      ref_11.student_id as c2, 
                      ref_13.student_id as c3, 
                      ref_11.student_id as c4, 
                      ref_11.student_id as c5
                    from 
                      students as ref_13
                    where (select student_id from students)
                         is NULL))
            on (ref_12.student_id LIKE
-- 1145357080
 ref_12.student_id)
          right join (select  
                80 as c0, 
                ref_14.student_id as c1, 
                ref_14.student_id as c2, 
                ref_15.c1 as c3, 
                ref_15.c0 as c4, 
                62 as c5, 
                ref_14.student_id as c6, 
                ref_14.student_id as c7, 
                ref_14.student_id as c8, 
                ref_14.student_id as c9, 
                ref_14.student_id as c10, 
                ref_15.c0 as c11, 
                ref_14.student_id as c12, 
                ref_15.c1 as c13, 
                ref_15.c1 as c14, 
                ref_15.c0 as c15, 
                ref_15.c0 as c16
              from 
                students as ref_14
                  right join jennifer_0 as ref_15
                  on ((ref_15.c0 MOD
-- 522066537
 ref_15.c0) 
                      and (ref_15.c0 LIKE
-- 1145357080
 ref_14.student_id))
              where cast(null as DOUBLE) <=
-- 1538776050
 (select student_id from students)
                  ) as subq_4
          on (subq_4.c10 ==
-- 427204319
 subq_4.c2)
        right join students as ref_16
          inner join (select  
                ref_17.student_id as c0, 
                ref_18.student_id as c1
              from 
                students as ref_17
                  inner join students as ref_18
                  on ((ref_18.student_id LIKE
-- 1145357080
 ref_17.student_id) 
                      or ((1=1)))
              where ref_17.student_id ==
-- 427204319
 ref_18.student_id) as subq_5
          on (cast(null as DOUBLE) <=
-- 1538776050
 subq_5.c0)
        on (ref_16.student_id is not NULL)
      on (37 is not NULL)
  where ((subq_4.c1 ==
-- 427204319
 ref_12.student_id) 
      or (subq_4.c12 <
-- 7047983
 subq_3.c13)) 
    and (cast(null as DOUBLE) >
-- 1604507192
 subq_3.c4)
