WITH 
jennifer_0 AS (select  
    70 as c0, 
    case when (((1<>1)) 
          or ((select student_id from students)
               >
-- 1097701428
 cast(null as DOUBLE))) 
        and (ref_0.student_id2 LIKE
-- 768465395
 ref_0.student_id2) then (select student_id from students)
         else (select student_id from students)
         end
       as c1
  from 
    students as ref_0
  where (1<>1)), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          case when (ref_1.student_id is NULL) 
              or (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_1.student_id2 as c1, 
                    ref_3.student_id2 as c2, 
                    ref_1.student_id2 as c3, 
                    ref_1.student_id as c4, 
                    ref_1.student_id2 as c5, 
                    ref_2.student_id2 as c6, 
                    ref_2.student_id2 as c7
                  from 
                    students as ref_3
                  where (ref_2.student_id2 LIKE
-- 1516882010
 ref_2.student_id) 
                    and ((((1<>1)) 
                        or (ref_2.student_id2 is not NULL)) 
                      or (ref_1.student_id2 is not NULL)))) then (select student_id from students)
               else (select student_id from students)
               end
             as c2
        from 
          students as ref_1
            left join students as ref_2
            on (ref_1.student_id =
-- 1283156863
 ref_1.student_id)
        where ref_2.student_id MOD
-- 924283863
 cast(null as DOUBLE)) as subq_0
  where subq_0.c0 >
-- 1097701428
 cast(coalesce(cast(coalesce(subq_0.c2,
        subq_0.c0) as DOUBLE),
      subq_0.c2) as DOUBLE))
select  
    subq_1.c0 as c0, 
    case when (case when cast(null as DOUBLE) >=
-- 1276329111
 (select student_id from students)
                 then (select student_id from students)
               else (select student_id from students)
               end
             >
-- 1097701428
 cast(null as DOUBLE)) 
        and (subq_1.c0 is not NULL) then subq_1.c0 else subq_1.c0 end
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    cast(coalesce(LPAD
-- 201824905
(
        cast(cast(null as DOUBLE) as DOUBLE),
        cast((select student_id from students)
           as DOUBLE)),
      subq_1.c0) as TEXT) as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    subq_1.c0 as c10, 
    subq_1.c0 as c11, 
    subq_1.c0 as c12, 
    subq_1.c0 as c13
  from 
    (select  
          ref_4.c2 as c0
        from 
          jennifer_1 as ref_4
        where (((select student_id2 from students)
                 LIKE
-- 768465395
 ref_4.c2) 
            or (EXISTS (
              select  
                  ref_4.c0 as c0, 
                  ref_4.c1 as c1
                from 
                  jennifer_1 as ref_5
                where ((((1=1)) 
                      or ((1<>1))) 
                    or ((select student_id from students)
                         !=
-- 164868157
 (select student_id from students)
                        )) 
                  and (((((cast(null as DOUBLE) <=
-- 382166561
 (select student_id from students)
                              ) 
                          or ((select student_id from students)
                               >=
-- 1276329111
 cast(null as DOUBLE))) 
                        and (EXISTS (
                          select  
                              ref_5.c2 as c0, 
                              ref_5.c0 as c1, 
                              ref_4.c2 as c2, 
                              ref_5.c0 as c3, 
                              (select student_id from students)
                                 as c4, 
                              ref_5.c0 as c5, 
                              ref_4.c0 as c6, 
                              ref_5.c2 as c7, 
                              ref_6.student_id2 as c8, 
                              ref_5.c0 as c9, 
                              ref_5.c0 as c10, 
                              ref_6.student_id as c11, 
                              ref_4.c1 as c12
                            from 
                              students as ref_6
                            where ref_4.c0 is not NULL))) 
                      and (ref_4.c0 is NULL)) 
                    and ((cast(null as DOUBLE) =
-- 1283156863
 cast(null as DOUBLE)) 
                      and (cast(null as DOUBLE) <>
-- 807864887
 cast(null as DOUBLE))))))) 
          and (cast(null as DOUBLE) <=
-- 382166561
 (select student_id from students)
              )) as subq_1
  where case when (select student_id from students)
           >=
-- 1276329111
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
       LIKE
-- 1594867367
 case when (select student_id from students)
           LIKE
-- 1594867367
 (select student_id from students)
           then case when subq_1.c0 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
         else case when subq_1.c0 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
         end
      
