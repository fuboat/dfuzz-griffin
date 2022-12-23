WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1, 
    case when (1=1) then subq_0.c0 else subq_0.c0 end
       as c2
  from 
    (select  
          case when (((EXISTS (
                    select  
                        ref_0.student_id as c0
                      from 
                        students as ref_1
                      where ((((ref_1.student_id2 LIKE
-- 2031286403
 cast(null as DOUBLE)) 
                              and (ref_1.student_id2 LIKE
-- 1146070203
 ref_1.student_id2)) 
                            and ((ref_1.student_id LIKE
-- 1908198220
 ref_0.student_id2) 
                              and ((1=1)))) 
                          or (EXISTS (
                            select  
                                48 as c0, 
                                (select student_id from students)
                                   as c1
                              from 
                                students as ref_2
                              where ((((1=1)) 
                                    and (EXISTS (
                                      select  
                                          ref_1.student_id2 as c0
                                        from 
                                          students as ref_3
                                        where ((1=1)) 
                                          and (ref_1.student_id >=
-- 1301989890
 ref_2.student_id)))) 
                                  or ((1<>1))) 
                                and ((1=1))))) 
                        or (ref_1.student_id2 LIKE
-- 2031286403
 ref_0.student_id))) 
                  or (ref_0.student_id2 is not NULL)) 
                or (ref_0.student_id =
-- 1594342280
 cast(null as DOUBLE))) 
              and ((ref_0.student_id <>
-- 2123826444
 cast(null as DOUBLE)) 
                or (ref_0.student_id LIKE
-- 1908198220
 ref_0.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          (select student_id from students)
             as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where ref_0.student_id >
-- 1224923618
 ref_0.student_id) as subq_0
  where subq_0.c0 >=
-- 1301989890
 subq_0.c0), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    50 as c3
  from 
    (select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where EXISTS (
          select  
              (select student_id2 from students)
                 as c0
            from 
              students as ref_5
                inner join students as ref_6
                on (ref_5.student_id <=
-- 1437626032
 ref_6.student_id)
            where (ref_4.student_id2 is not NULL) 
              or (((1=1)) 
                and (((ref_5.student_id <>
-- 2123826444
 ref_6.student_id) 
                    and ((ref_5.student_id !=
-- 660765403
 ref_4.student_id) 
                      or (((1=1)) 
                        or ((1=1))))) 
                  and (ref_4.student_id is not NULL))))) as subq_1
  where (1=1))
select  
    (select student_id from students)
       as c0, 
    49 as c1
  from 
    (select  
          ref_12.c1 as c0
        from 
          students as ref_7
                  inner join students as ref_8
                  on (ref_8.student_id <
-- 1432074123
 ref_7.student_id)
                inner join students as ref_9
                on ((((select student_id from students)
                           <>
-- 2123826444
 ref_9.student_id) 
                      and ((1<>1))) 
                    and (((ref_8.student_id >
-- 1224923618
 ref_9.student_id) 
                        or ((ref_7.student_id is NULL) 
                          or ((ref_8.student_id <
-- 1432074123
 ref_8.student_id) 
                            and (ref_7.student_id =
-- 1594342280
 ref_7.student_id)))) 
                      and (ref_7.student_id <
-- 1432074123
 ref_8.student_id)))
              inner join jennifer_1 as ref_10
              on ((ref_7.student_id LIKE
-- 842546208
 ref_10.c0) 
                  and (((1=1)) 
                    and ((1<>1))))
            left join jennifer_1 as ref_11
              right join jennifer_0 as ref_12
              on (ref_11.c0 ==
-- 1841723330
 ref_11.c0)
            on (ref_11.c1 MOD
-- 1143551670
 ref_12.c2)
        where 43 is NULL) as subq_2
  where (cast(null as DOUBLE) <
-- 1432074123
 cast(nullif(cast(null as DOUBLE),
        (select student_id from students)
          ) as DOUBLE)) 
    or (subq_2.c0 is NULL)
