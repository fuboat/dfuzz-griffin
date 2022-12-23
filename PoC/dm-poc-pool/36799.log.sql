select  
  ref_0.student_id as c0, 
  OCTET_LENGTH
-- 1223934234
(
    cast(ref_0.student_id2 as TEXT)) as c1, 
  ref_0.student_id2 as c2, 
  ref_0.student_id2 as c3, 
  ref_0.student_id2 as c4, 
  cast(nullif(97,
    cast(nullif(case when (1=1) then case when EXISTS (
            select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where 56 is NULL) then 81 else 81 end
           else case when EXISTS (
            select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where 56 is NULL) then 81 else 81 end
           end
        ,
      cast(nullif(cast(nullif(case when ((EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_0.student_id as c1, 
                      ref_2.student_id as c2, 
                      ref_2.student_id as c3
                    from 
                      students as ref_2
                    where (1=1))) 
                and ((((ref_0.student_id is not NULL) 
                      or (ref_0.student_id2 LIKE
-- 740045205
 cast(null as TEXT))) 
                    and ((ref_0.student_id MOD
-- 411384235
 cast(null as DOUBLE)) 
                      or (((EXISTS (
                            select  
                                ref_0.student_id2 as c0, 
                                ref_3.student_id as c1, 
                                65 as c2, 
                                ref_3.student_id as c3
                              from 
                                students as ref_3
                              where ref_3.student_id <=
-- 101803481
 ref_3.student_id)) 
                          or (EXISTS (
                            select  
                                ref_0.student_id as c0, 
                                ref_4.student_id2 as c1, 
                                ref_4.student_id2 as c2, 
                                ref_4.student_id2 as c3, 
                                (select student_id2 from students)
                                   as c4, 
                                ref_4.student_id as c5, 
                                ref_4.student_id2 as c6, 
                                ref_4.student_id2 as c7, 
                                ref_0.student_id as c8, 
                                (select student_id2 from students)
                                   as c9, 
                                ref_4.student_id as c10, 
                                ref_0.student_id as c11
                              from 
                                students as ref_4
                              where (1=1)))) 
                        and (EXISTS (
                          select  
                              ref_0.student_id2 as c0, 
                              ref_0.student_id as c1, 
                              ref_0.student_id as c2, 
                              ref_0.student_id2 as c3
                            from 
                              students as ref_5
                            where ref_0.student_id2 is not NULL))))) 
                  or (ref_0.student_id2 is not NULL))) 
              or ((select student_id from students)
                   <
-- 822432531
 ref_0.student_id) then 100 else 100 end
            ,
          58) as INT),
        case when ref_0.student_id2 is not NULL then 64 else 64 end
          ) as INT)) as INT)) as INT) as c5, 
  (select student_id from students)
     as c6, 
  cast(coalesce(case when (1<>1) then ref_0.student_id else ref_0.student_id end
      ,
    ref_0.student_id) as DOUBLE) as c7, 
  ref_0.student_id2 as c8, 
  ref_0.student_id2 as c9, 
  ref_0.student_id as c10, 
  IDENT_SEED
-- 1387820331
(
    cast(ref_0.student_id as DOUBLE)) as c11, 
  ref_0.student_id as c12, 
  ref_0.student_id2 as c13, 
  ref_0.student_id as c14, 
  ref_0.student_id2 as c15
from 
  students as ref_0
where (ref_0.student_id !=
-- 1573012523
 ref_0.student_id) 
  and ((case when EXISTS (
          select  
              ref_6.student_id as c0, 
              ref_0.student_id2 as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id2 as c3
            from 
              students as ref_6
            where (EXISTS (
                select  
                    ref_0.student_id as c0
                  from 
                    students as ref_7
                  where (ref_7.student_id >=
-- 1983353247
 ref_6.student_id) 
                    or (ref_7.student_id !=
-- 1573012523
 cast(null as DOUBLE)))) 
              or (ref_0.student_id LIKE
-- 1926084538
 ref_6.student_id2)) then ref_0.student_id else ref_0.student_id end
         !=
-- 1573012523
 ref_0.student_id) 
    or (ref_0.student_id <
-- 822432531
 ref_0.student_id))