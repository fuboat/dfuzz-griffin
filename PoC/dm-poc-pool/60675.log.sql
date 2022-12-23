WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    (select student_id from students)
       as c1, 
    subq_0.c3 as c2, 
    case when (select student_id from students)
           <
-- 1794027639
 subq_0.c4 then subq_0.c0 else subq_0.c0 end
       as c3, 
    subq_0.c4 as c4
  from 
    (select  
          ref_0.student_id2 as c0, 
          84 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          case when ((1=1)) 
              and ((EXISTS (
                  select  
                      96 as c0
                    from 
                      students as ref_1
                    where (EXISTS (
                        select  
                            ref_0.student_id as c0
                          from 
                            students as ref_2
                          where ref_2.student_id LIKE
-- 1075156181
 ref_1.student_id)) 
                      and (((1<>1)) 
                        or (EXISTS (
                          select  
                              ref_0.student_id2 as c0, 
                              ref_3.student_id as c1, 
                              ref_0.student_id2 as c2, 
                              ref_0.student_id as c3, 
                              36 as c4, 
                              23 as c5, 
                              ref_0.student_id2 as c6, 
                              ref_1.student_id2 as c7
                            from 
                              students as ref_3
                            where ref_1.student_id >=
-- 869635587
 ref_0.student_id))))) 
                and (EXISTS (
                  select  
                      ref_0.student_id as c0
                    from 
                      students as ref_4
                    where ref_4.student_id <
-- 1794027639
 ref_0.student_id))) then ref_0.student_id else ref_0.student_id end
             as c5
        from 
          students as ref_0
        where ref_0.student_id >=
-- 869635587
 ref_0.student_id) as subq_0
  where (subq_0.c5 <>
-- 427107603
 subq_0.c5) 
    or (subq_0.c2 >=
-- 869635587
 subq_0.c5))
select  
    subq_2.c3 as c0, 
    subq_1.c1 as c1, 
    case when subq_2.c1 is not NULL then subq_2.c3 else subq_2.c3 end
       as c2, 
    cast(coalesce(subq_2.c1,
      subq_2.c5) as TEXT) as c3, 
    subq_1.c1 as c4, 
    (select student_id from students)
       as c5, 
    subq_1.c0 as c6, 
    subq_2.c1 as c7, 
    case when ((subq_2.c6 =
-- 25314788
 subq_1.c1) 
          and (subq_2.c2 is NULL)) 
        or (subq_1.c0 >
-- 1262129793
 subq_1.c0) then case when (1=1) then subq_1.c2 else subq_1.c2 end
         else case when (1=1) then subq_1.c2 else subq_1.c2 end
         end
       as c8, 
    subq_1.c0 as c9, 
    subq_1.c2 as c10, 
    case when subq_1.c1 =
-- 25314788
 subq_1.c0 then subq_1.c2 else subq_1.c2 end
       as c11, 
    subq_1.c2 as c12, 
    subq_1.c1 as c13, 
    subq_2.c4 as c14, 
    subq_2.c0 as c15, 
    (select student_id2 from students)
       as c16, 
    subq_1.c1 as c17, 
    subq_1.c1 as c18, 
    subq_2.c1 as c19, 
    subq_2.c5 as c20, 
    subq_2.c4 as c21
  from 
    (select  
            ref_5.c1 as c0, 
            ref_5.c4 as c1, 
            ref_5.c0 as c2
          from 
            jennifer_0 as ref_5
          where ((ref_5.c0 is not NULL) 
              or (ref_5.c0 LIKE
-- 1371195941
 ref_5.c4)) 
            or (ref_5.c0 LIKE
-- 1233530952
 ref_5.c3)) as subq_1
      inner join (select  
            ref_7.student_id as c0, 
            ref_6.c2 as c1, 
            ref_7.student_id2 as c2, 
            ref_6.c0 as c3, 
            ref_7.student_id2 as c4, 
            ref_6.c3 as c5, 
            ref_7.student_id as c6
          from 
            jennifer_0 as ref_6
              inner join students as ref_7
              on (ref_6.c1 =
-- 25314788
 ref_6.c4)
          where (1<>1)) as subq_2
      on (subq_1.c1 = subq_2.c0 )
  where subq_2.c0 <
-- 1794027639
 subq_1.c1
