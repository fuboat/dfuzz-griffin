WITH 
jennifer_0 AS (select  
    case when ((1<>1)) 
        and ((1<>1)) then subq_0.c5 else subq_0.c5 end
       as c0, 
    subq_0.c6 as c1, 
    40 as c2, 
    subq_0.c7 as c3, 
    25 as c4, 
    subq_0.c0 as c5, 
    subq_0.c2 as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id2 as c3, 
                  ref_0.student_id2 as c4
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 1932874974
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7
        from 
          students as ref_0
        where (ref_0.student_id >=
-- 701807124
 ref_0.student_id) 
          or (ref_0.student_id MOD
-- 408671759
 ref_0.student_id)) as subq_0
  where subq_0.c3 >=
-- 701807124
 case when cast(coalesce(subq_0.c3,
          subq_0.c1) as DOUBLE) >=
-- 701807124
 cast(nullif(subq_0.c1,
          cast(null as DOUBLE)) as DOUBLE) then subq_0.c3 else subq_0.c3 end
      )
select  
    ref_7.student_id2 as c0, 
    ref_4.c4 as c1, 
    ref_2.student_id2 as c2, 
    ref_4.c5 as c3, 
    ref_2.student_id as c4, 
    ref_4.c1 as c5, 
    ref_3.student_id as c6, 
    ref_4.c6 as c7, 
    ref_2.student_id2 as c8
  from 
    students as ref_2
            left join students as ref_3
            on (ref_3.student_id2 LIKE
-- 689155066
 ref_2.student_id2)
          inner join jennifer_0 as ref_4
          on ((ref_4.c0 >
-- 1281957436
 ref_4.c0) 
              and ((ref_4.c0 <
-- 1542106687
 (select student_id from students)
                    ) 
                and (ref_4.c0 <
-- 1542106687
 ref_2.student_id)))
        inner join (select  
              ref_6.student_id2 as c0, 
              ref_5.student_id2 as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id as c3, 
              ref_5.student_id2 as c4, 
              (select student_id2 from students)
                 as c5, 
              100 as c6, 
              ref_5.student_id2 as c7, 
              ref_5.student_id2 as c8, 
              ref_5.student_id2 as c9, 
              ref_5.student_id2 as c10, 
              ref_5.student_id2 as c11, 
              ref_6.student_id2 as c12, 
              ref_6.student_id as c13, 
              ref_6.student_id as c14, 
              ref_6.student_id2 as c15, 
              ref_5.student_id2 as c16, 
              ref_5.student_id as c17, 
              ref_6.student_id2 as c18, 
              ref_5.student_id2 as c19, 
              ref_5.student_id2 as c20, 
              ref_5.student_id2 as c21, 
              ref_6.student_id as c22, 
              ref_5.student_id as c23, 
              (select student_id2 from students)
                 as c24, 
              ref_5.student_id2 as c25, 
              ref_5.student_id2 as c26, 
              ref_6.student_id as c27, 
              ref_5.student_id as c28, 
              ref_6.student_id2 as c29
            from 
              students as ref_5
                right join students as ref_6
                on ((select student_id from students)
                       LIKE
-- 1712268428
 (select student_id2 from students)
                      )
            where ref_5.student_id ==
-- 2022337363
 ref_5.student_id) as subq_1
        on (ref_3.student_id is not NULL)
      right join students as ref_7
      on (ref_2.student_id is NULL)
  where case when subq_1.c28 >
-- 1281957436
 subq_1.c28 then ref_2.student_id else ref_2.student_id end
       <>
-- 336728279
 ref_4.c0
