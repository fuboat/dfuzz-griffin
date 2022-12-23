WITH 
jennifer_0 AS (select  
    subq_1.c3 as c0, 
    subq_1.c2 as c1, 
    subq_1.c5 as c2
  from 
    (select  
          subq_0.c3 as c0, 
          subq_0.c1 as c1, 
          subq_0.c1 as c2, 
          subq_0.c1 as c3, 
          subq_0.c3 as c4, 
          case when EXISTS (
              select distinct 
                  subq_0.c2 as c0
                from 
                  students as ref_2
                where ref_2.student_id LIKE
-- 410409117
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
             as c5
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_1.student_id as c4
              from 
                students as ref_0
                  inner join students as ref_1
                  on (ref_0.student_id2 is NULL)
              where ((ref_0.student_id LIKE
-- 1941690360
 ref_1.student_id) 
                  or (ref_1.student_id <>
-- 400000569
 ref_1.student_id)) 
                and (ref_1.student_id is not NULL)) as subq_0
        where subq_0.c2 !=
-- 733053144
 subq_0.c4) as subq_1
  where cast(coalesce(case when (((cast(null as DOUBLE) =
-- 337453826
 cast(null as DOUBLE)) 
              and ((((select student_id from students)
                       <=
-- 1900553541
 cast(null as DOUBLE)) 
                  or (subq_1.c5 is NULL)) 
                and (subq_1.c3 LIKE
-- 1516266761
 subq_1.c3))) 
            and (EXISTS (
              select  
                  ref_3.student_id as c0
                from 
                  students as ref_3
                where ref_3.student_id2 is NULL))) 
          and (subq_1.c5 LIKE
-- 1516266761
 subq_1.c2) then case when (select student_id from students)
               !=
-- 733053144
 (select student_id from students)
               then cast(coalesce(cast(null as DOUBLE),
            cast(null as DOUBLE)) as DOUBLE) else cast(coalesce(cast(null as DOUBLE),
            cast(null as DOUBLE)) as DOUBLE) end
           else case when (select student_id from students)
               !=
-- 733053144
 (select student_id from students)
               then cast(coalesce(cast(null as DOUBLE),
            cast(null as DOUBLE)) as DOUBLE) else cast(coalesce(cast(null as DOUBLE),
            cast(null as DOUBLE)) as DOUBLE) end
           end
        ,
      cast(coalesce(cast(null as DOUBLE),
        case when EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id2 as c2, 
                subq_1.c4 as c3, 
                subq_1.c5 as c4, 
                ref_4.student_id2 as c5, 
                subq_1.c2 as c6, 
                subq_1.c3 as c7
              from 
                students as ref_4
              where ref_4.student_id >=
-- 1450956042
 ref_4.student_id) then cast(null as DOUBLE) else cast(null as DOUBLE) end
          ) as DOUBLE)) as DOUBLE) LIKE
-- 410409117
 subq_1.c1)
select  
    ref_12.student_id2 as c0, 
    ref_10.student_id as c1
  from 
    (select  
                ref_6.student_id as c0, 
                33 as c1, 
                ref_5.student_id2 as c2, 
                ref_6.student_id as c3, 
                ref_5.student_id2 as c4, 
                ref_6.student_id as c5, 
                ref_5.student_id as c6
              from 
                students as ref_5
                  left join students as ref_6
                  on (ref_5.student_id <=
-- 1900553541
 ref_5.student_id)
              where ref_6.student_id is not NULL) as subq_2
          right join students as ref_7
            left join jennifer_0 as ref_8
            on (((cast(null as DOUBLE) MOD
-- 1866000081
 (select student_id from students)
                      ) 
                  and ((ref_8.c1 is not NULL) 
                    or (((1=1)) 
                      and (ref_8.c0 LIKE
-- 1516266761
 ref_7.student_id2)))) 
                and (ref_7.student_id ==
-- 1081174232
 ref_7.student_id))
          on (subq_2.c5 = ref_7.student_id )
        left join jennifer_0 as ref_9
          left join students as ref_10
          on (ref_10.student_id >=
-- 1450956042
 ref_10.student_id)
        on (subq_2.c2 LIKE
-- 847228023
 subq_2.c5)
      left join students as ref_11
        left join students as ref_12
            inner join students as ref_13
            on ((ref_13.student_id is NULL) 
                and (((1=1)) 
                  and ((EXISTS (
                      select  
                          ref_12.student_id2 as c0, 
                          ref_14.student_id2 as c1, 
                          10 as c2
                        from 
                          students as ref_14
                        where (1=1))) 
                    and ((1<>1)))))
          right join students as ref_15
          on (ref_12.student_id = ref_15.student_id )
        on (ref_12.student_id LIKE
-- 1941690360
 ref_13.student_id)
      on (subq_2.c6 ==
-- 1081174232
 ref_12.student_id)
  where (ref_11.student_id is NULL) 
    or (ref_12.student_id >=
-- 1450956042
 (select student_id from students)
        )
