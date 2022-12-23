WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1, 
    subq_0.c2 as c2, 
    subq_0.c1 as c3, 
    (select student_id2 from students)
       as c4, 
    case when ((subq_0.c0 >=
-- 335486058
 subq_0.c0) 
          or (subq_0.c1 LIKE
-- 680720613
 subq_0.c0)) 
        and (subq_0.c0 ==
-- 1931101489
 (select student_id from students)
            ) then subq_0.c2 else subq_0.c2 end
       as c5
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_0.student_id2 as c1
                from 
                  students as ref_2
                where ((ref_0.student_id2 LIKE
-- 680720613
 ref_2.student_id) 
                    or (ref_2.student_id >=
-- 335486058
 ref_1.student_id)) 
                  or ((1<>1))) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_1.student_id2 as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
            right join students as ref_1
            on (ref_0.student_id is NULL)
        where ref_1.student_id is not NULL) as subq_0
  where subq_0.c1 LIKE
-- 1916928191
 case when (EXISTS (
          select  
              subq_0.c2 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id as c2, 
              subq_0.c1 as c3
            from 
              students as ref_3
            where ref_3.student_id MOD
-- 1270186431
 cast(null as DOUBLE))) 
        and ((subq_0.c0 !=
-- 593441089
 subq_0.c0) 
          and ((subq_0.c0 <>
-- 335612604
 subq_0.c0) 
            or ((subq_0.c0 LIKE
-- 590721820
 subq_0.c0) 
              and ((1=1))))) then subq_0.c1 else subq_0.c1 end
      )
select  
    ref_7.c0 as c0, 
    ref_5.c4 as c1, 
    subq_1.c1 as c2, 
    subq_1.c0 as c3
  from 
    (select  
              20 as c0, 
              ref_4.student_id as c1
            from 
              students as ref_4
            where ((select student_id from students)
                   >=
-- 335486058
 ref_4.student_id) 
              or (ref_4.student_id >=
-- 335486058
 ref_4.student_id)) as subq_1
        left join jennifer_0 as ref_5
        on (((1<>1)) 
            or ((subq_1.c1 !=
-- 593441089
 subq_1.c1) 
              or (EXISTS (
                select  
                    subq_1.c0 as c0, 
                    ref_6.student_id as c1, 
                    subq_1.c1 as c2
                  from 
                    students as ref_6
                  where (ref_5.c0 =
-- 965234660
 ref_5.c2) 
                    and ((select student_id from students)
                         LIKE
-- 590721820
 ref_5.c2)))))
      left join jennifer_0 as ref_7
      on (ref_5.c1 <>
-- 335612604
 ref_7.c2)
  where ref_7.c2 ==
-- 1931101489
 subq_1.c1
