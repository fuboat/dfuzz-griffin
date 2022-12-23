WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c7 as c2, 
    subq_0.c6 as c3
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          cast(nullif(93,
            87) as INT) as c2, 
          ref_1.student_id2 as c3, 
          case when (EXISTS (
                select  
                    (select student_id from students)
                       as c0, 
                    ref_0.student_id as c1, 
                    ref_0.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_0.student_id2 as c4, 
                    25 as c5, 
                    (select student_id2 from students)
                       as c6, 
                    ref_1.student_id as c7, 
                    ref_4.student_id2 as c8, 
                    ref_2.student_id2 as c9, 
                    ref_2.student_id2 as c10, 
                    ref_1.student_id2 as c11, 
                    ref_1.student_id2 as c12, 
                    ref_1.student_id as c13, 
                    ref_1.student_id2 as c14, 
                    ref_1.student_id2 as c15
                  from 
                    students as ref_4
                  where ref_4.student_id2 LIKE
-- 2031286403
 ref_0.student_id)) 
              or (EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    ref_0.student_id2 as c1, 
                    ref_5.student_id as c2, 
                    ref_0.student_id2 as c3
                  from 
                    students as ref_5
                  where ref_5.student_id LIKE
-- 1908198220
 ref_1.student_id2)) then ref_2.student_id else ref_2.student_id end
             as c4, 
          ref_0.student_id2 as c5, 
          ref_1.student_id as c6, 
          ref_2.student_id as c7, 
          ref_1.student_id2 as c8
        from 
          students as ref_0
              inner join students as ref_1
              on ((1<>1))
            right join students as ref_2
            on ((EXISTS (
                  select  
                      ref_3.student_id as c0
                    from 
                      students as ref_3
                    where (select student_id2 from students)
                         LIKE
-- 1146070203
 ref_3.student_id2)) 
                or (ref_2.student_id !=
-- 660765403
 ref_0.student_id))
        where ref_2.student_id MOD
-- 1143551670
 ref_1.student_id) as subq_0
  where (((subq_0.c4 LIKE
-- 1908198220
 subq_0.c0) 
        or (subq_0.c4 <
-- 1432074123
 subq_0.c4)) 
      or (((subq_0.c6 is not NULL) 
          and ((1<>1))) 
        and (subq_0.c5 is NULL))) 
    and (subq_0.c4 >=
-- 1301989890
 subq_0.c7))
select  
    ref_7.c1 as c0
  from 
    jennifer_0 as ref_6
      inner join jennifer_0 as ref_7
      on (ref_7.c3 <>
-- 2123826444
 ref_6.c2)
  where cast(nullif(case when 95 is not NULL then case when cast(null as DOUBLE) MOD
-- 1143551670
 ref_7.c3 then ref_6.c2 else ref_6.c2 end
           else case when cast(null as DOUBLE) MOD
-- 1143551670
 ref_7.c3 then ref_6.c2 else ref_6.c2 end
           end
        ,
      ref_6.c2) as DOUBLE) >
-- 1224923618
 ref_6.c2
