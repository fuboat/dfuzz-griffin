WITH 
jennifer_0 AS (select  
    DIFFERENCE
-- 1754441986
(
      cast(subq_0.c0 as TEXT),
      cast((select student_id from students)
         as DOUBLE)) as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when (((1=1)) 
                and (EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      74 as c1, 
                      ref_1.student_id2 as c2, 
                      ref_1.student_id as c3, 
                      ref_1.student_id2 as c4, 
                      ref_0.student_id as c5, 
                      ref_0.student_id as c6, 
                      ref_0.student_id2 as c7, 
                      ref_1.student_id as c8, 
                      ref_0.student_id2 as c9
                    from 
                      students as ref_1
                    where (ref_1.student_id =
-- 595827412
 ref_1.student_id) 
                      and (ref_1.student_id2 is not NULL)))) 
              or (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_2.student_id2 as c1, 
                    ref_2.student_id as c2, 
                    ref_0.student_id as c3, 
                    ref_2.student_id as c4, 
                    ref_0.student_id as c5, 
                    ref_0.student_id2 as c6, 
                    ref_2.student_id as c7, 
                    ref_0.student_id2 as c8, 
                    (select student_id2 from students)
                       as c9, 
                    ref_2.student_id as c10, 
                    ref_2.student_id2 as c11, 
                    ref_2.student_id2 as c12, 
                    ref_0.student_id as c13, 
                    ref_0.student_id2 as c14, 
                    ref_0.student_id2 as c15, 
                    ref_0.student_id as c16, 
                    ref_0.student_id as c17
                  from 
                    students as ref_2
                  where ref_2.student_id LIKE
-- 1192623476
 ref_2.student_id2)) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id =
-- 595827412
 ref_0.student_id) as subq_0
  where cast(null as DOUBLE) MOD
-- 375861065
 COALESCE
-- 1215797266
(
      cast(case when (cast(null as DOUBLE) >
-- 996088853
 cast(null as DOUBLE)) 
          or (cast(null as DOUBLE) MOD
-- 375861065
 (select student_id from students)
              ) then IFNULL
-- 308499408
(
          cast(subq_0.c0 as TEXT),
          cast(cast(null as DOUBLE) as DOUBLE)) else IFNULL
-- 308499408
(
          cast(subq_0.c0 as TEXT),
          cast(cast(null as DOUBLE) as DOUBLE)) end
         as DOUBLE),
      cast(case when ((select student_id from students)
               MOD
-- 375861065
 (select student_id from students)
              ) 
          or (cast(null as DOUBLE) LIKE
-- 1987267562
 cast(null as DOUBLE)) then subq_0.c0 else subq_0.c0 end
         as TEXT)))
select  
    case when (ref_12.student_id <
-- 1938088958
 ref_11.student_id) 
        and (((ref_14.student_id MOD
-- 375861065
 ref_12.student_id) 
            or (ref_11.student_id ==
-- 2121234768
 ref_12.student_id)) 
          or (((ref_4.student_id >
-- 996088853
 ref_7.student_id) 
              or ((1<>1))) 
            and (ref_11.student_id <
-- 1938088958
 cast(null as DOUBLE)))) then ref_8.c0 else ref_8.c0 end
       as c0, 
    (select student_id from students)
       as c1
  from 
    students as ref_3
      inner join students as ref_4
                right join jennifer_0 as ref_5
                on (ref_4.student_id is NULL)
              right join students as ref_6
              on (ref_6.student_id <=
-- 378219289
 ref_6.student_id)
            left join students as ref_7
            on (ref_5.c1 LIKE
-- 1242156461
 ref_6.student_id)
          inner join jennifer_0 as ref_8
            right join students as ref_9
            on ((select student_id from students)
                   <>
-- 1897091332
 ref_9.student_id)
          on (ref_6.student_id = ref_9.student_id )
        inner join jennifer_0 as ref_10
          inner join students as ref_11
              left join students as ref_12
              on ((1=1))
            right join students as ref_13
              right join students as ref_14
              on (((ref_14.student_id MOD
-- 375861065
 ref_13.student_id) 
                    and (ref_14.student_id LIKE
-- 1987267562
 ref_14.student_id)) 
                  and (ref_13.student_id <>
-- 1897091332
 ref_14.student_id))
            on (ref_14.student_id <
-- 1938088958
 (select student_id from students)
                  )
          on ((((1<>1)) 
                or (ref_11.student_id2 LIKE
-- 1242156461
 ref_11.student_id)) 
              and (ref_10.c1 LIKE
-- 1242156461
 ref_11.student_id))
        on (ref_11.student_id2 is NULL)
      on ((ref_13.student_id =
-- 595827412
 ref_12.student_id) 
          or ((ref_4.student_id2 LIKE
-- 1242156461
 cast(null as DOUBLE)) 
            or ((select student_id from students)
                 is not NULL)))
  where (ref_13.student_id LIKE
-- 1987267562
 ref_4.student_id) 
    or (ref_14.student_id2 is NULL)
