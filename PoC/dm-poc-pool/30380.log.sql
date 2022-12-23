WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c2 as c3, 
    subq_0.c2 as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6
  from 
    (select  
          case when ((ref_0.student_id MOD
-- 1270186431
 ref_0.student_id) 
                or (EXISTS (
                  select  
                      ref_1.student_id as c0, 
                      ref_0.student_id2 as c1, 
                      ref_1.student_id as c2
                    from 
                      students as ref_1
                    where ref_0.student_id <>
-- 335612604
 ref_1.student_id))) 
              and ((((EXISTS (
                      select  
                          ref_0.student_id as c0
                        from 
                          students as ref_2
                        where ref_0.student_id2 LIKE
-- 680720613
 (select student_id from students)
                            )) 
                    or (cast(null as DOUBLE) =
-- 965234660
 ref_0.student_id)) 
                  and ((ref_0.student_id <=
-- 657129085
 ref_0.student_id) 
                    and (ref_0.student_id >
-- 928096382
 ref_0.student_id))) 
                or (EXISTS (
                  select  
                      ref_3.student_id2 as c0, 
                      ref_3.student_id as c1
                    from 
                      students as ref_3
                    where (ref_0.student_id =
-- 965234660
 cast(null as DOUBLE)) 
                      or ((EXISTS (
                          select  
                              ref_0.student_id as c0, 
                              ref_4.student_id as c1, 
                              ref_4.student_id2 as c2
                            from 
                              students as ref_4
                            where (1<>1))) 
                        and (((1=1)) 
                          or (ref_3.student_id LIKE
-- 590721820
 ref_0.student_id)))))) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where ((select student_id2 from students)
               is NULL) 
          and (EXISTS (
            select  
                ref_0.student_id2 as c0
              from 
                students as ref_5
              where ref_0.student_id >=
-- 335486058
 ref_5.student_id))) as subq_0
  where LENGTH
-- 388813760
(
      cast(subq_0.c0 as DOUBLE)) ==
-- 1931101489
 subq_0.c0)
select  
    subq_1.c2 as c0, 
    subq_1.c5 as c1, 
    subq_1.c0 as c2, 
    subq_1.c3 as c3, 
    subq_1.c0 as c4, 
    subq_1.c5 as c5, 
    subq_1.c6 as c6, 
    subq_1.c1 as c7, 
    LCASE
-- 1777381216
(
      cast(subq_1.c5 as DOUBLE)) as c8, 
    case when subq_1.c2 LIKE
-- 1916928191
 subq_1.c6 then subq_1.c1 else subq_1.c1 end
       as c9, 
    subq_1.c5 as c10, 
    cast(coalesce(cast(nullif(subq_1.c4,
        subq_1.c5) as DOUBLE),
      subq_1.c3) as DOUBLE) as c11
  from 
    (select  
          ref_6.c6 as c0, 
          ref_7.student_id as c1, 
          ref_6.c6 as c2, 
          ref_6.c1 as c3, 
          ref_6.c3 as c4, 
          (select student_id from students)
             as c5, 
          ref_7.student_id2 as c6
        from 
          jennifer_0 as ref_6
            right join students as ref_7
            on (ref_6.c4 ==
-- 1931101489
 ref_6.c4)
        where EXISTS (
          select  
              ref_6.c1 as c0
            from 
              jennifer_0 as ref_8
            where ref_6.c0 is not NULL)) as subq_1
  where subq_1.c3 <
-- 1533193837
 cast(null as DOUBLE)
