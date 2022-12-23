WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    SUBSTRING
-- 2077058166
(
      cast(subq_0.c2 as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) as c2, 
    subq_0.c1 as c3, 
    50 as c4, 
    subq_0.c2 as c5, 
    cast(coalesce(REPEAT
-- 750995456
(
        cast(subq_0.c2 as DOUBLE),
        cast(subq_0.c2 as DOUBLE)),
      case when subq_0.c1 =
-- 1568877670
 case when subq_0.c2 LIKE
-- 1427000875
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
             then subq_0.c0 else subq_0.c0 end
        ) as TEXT) as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          case when ((ref_0.student_id <
-- 832977169
 ref_0.student_id) 
                and (EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      ref_0.student_id2 as c1, 
                      ref_1.student_id as c2, 
                      ref_0.student_id2 as c3, 
                      ref_1.student_id2 as c4, 
                      ref_0.student_id as c5
                    from 
                      students as ref_1
                    where EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_2.student_id2 as c1
                        from 
                          students as ref_2
                        where (ref_1.student_id2 LIKE
-- 1855426771
 ref_1.student_id) 
                          or ((1=1)))))) 
              and (EXISTS (
                select  
                    8 as c0
                  from 
                    students as ref_3
                  where ref_0.student_id MOD
-- 273327029
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c2, 
          83 as c3
        from 
          students as ref_0
        where ref_0.student_id >=
-- 1441434348
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_4.student_id2 as c0, 
        ref_4.student_id as c1, 
        cast(coalesce(61,
          subq_0.c3) as INT) as c2, 
        GREATEST
-- 2006934879
(
          cast(subq_0.c0 as TEXT),
          cast(subq_0.c0 as TEXT)) as c3, 
        subq_0.c2 as c4, 
        ref_5.student_id2 as c5, 
        ref_4.student_id as c6, 
        ref_5.student_id2 as c7
      from 
        students as ref_4
          inner join students as ref_5
          on ((subq_0.c2 >
-- 1680069530
 subq_0.c2) 
              and ((select student_id from students)
                   >=
-- 1441434348
 subq_0.c1))
      where ref_4.student_id is not NULL))
select  
    subq_1.c11 as c0
  from 
    (select  
          ref_7.c5 as c0, 
          ref_7.c0 as c1, 
          ref_7.c2 as c2, 
          ref_7.c4 as c3, 
          ref_6.c0 as c4, 
          ref_7.c4 as c5, 
          ref_6.c3 as c6, 
          ref_6.c5 as c7, 
          ref_7.c2 as c8, 
          ref_10.student_id2 as c9, 
          ref_6.c1 as c10, 
          ref_10.student_id2 as c11, 
          ref_7.c1 as c12, 
          ref_10.student_id2 as c13, 
          ref_7.c4 as c14, 
          ref_9.student_id as c15, 
          ref_6.c3 as c16, 
          ref_6.c4 as c17, 
          ref_9.student_id2 as c18, 
          ref_6.c4 as c19, 
          ref_9.student_id2 as c20, 
          ref_7.c3 as c21, 
          ref_7.c0 as c22, 
          ref_7.c2 as c23, 
          (select student_id2 from students)
             as c24, 
          ref_10.student_id2 as c25, 
          ref_10.student_id2 as c26, 
          ref_10.student_id as c27, 
          ref_6.c3 as c28, 
          ref_6.c5 as c29, 
          48 as c30, 
          ref_9.student_id as c31
        from 
          jennifer_0 as ref_6
                inner join jennifer_0 as ref_7
                on (EXISTS (
                    select  
                        ref_8.student_id as c0, 
                        ref_6.c0 as c1, 
                        ref_6.c5 as c2, 
                        ref_6.c0 as c3
                      from 
                        students as ref_8
                      where cast(null as DOUBLE) >=
-- 1441434348
 ref_7.c0))
              inner join students as ref_9
              on (ref_7.c5 = ref_9.student_id )
            left join students as ref_10
            on (ref_6.c5 = ref_10.student_id )
        where ref_10.student_id is not NULL) as subq_1
  where cast(null as DOUBLE) =
-- 1568877670
 subq_1.c28
