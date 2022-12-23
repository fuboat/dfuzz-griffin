WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          case when ((ref_0.student_id is NULL) 
                or (EXISTS (
                  select  
                      ref_1.student_id2 as c0, 
                      ref_1.student_id2 as c1
                    from 
                      students as ref_1
                    where (ref_0.student_id is NULL) 
                      or (ref_1.student_id LIKE
-- 1773227968
 ref_0.student_id)))) 
              or (ref_0.student_id !=
-- 1633066900
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c3, 
          ref_0.student_id as c4
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where (select student_id from students)
       <
-- 547305418
 subq_0.c3)
select  
    ref_3.c0 as c0, 
    42 as c1, 
    15 as c2, 
    (select student_id2 from students)
       as c3, 
    ref_7.c0 as c4
  from 
    jennifer_0 as ref_2
          inner join jennifer_0 as ref_3
          on (ref_2.c0 <
-- 547305418
 ref_3.c0)
        left join (select  
              ref_5.c0 as c0, 
              ref_4.c0 as c1, 
              ref_5.c0 as c2, 
              ref_5.c0 as c3, 
              ref_5.c0 as c4
            from 
              jennifer_0 as ref_4
                inner join jennifer_0 as ref_5
                on (EXISTS (
                    select  
                        ref_5.c0 as c0, 
                        ref_5.c0 as c1, 
                        ref_6.c0 as c2, 
                        ref_6.c0 as c3, 
                        ref_5.c0 as c4, 
                        ref_4.c0 as c5, 
                        ref_5.c0 as c6, 
                        ref_6.c0 as c7, 
                        ref_5.c0 as c8, 
                        ref_5.c0 as c9, 
                        ref_4.c0 as c10, 
                        ref_5.c0 as c11
                      from 
                        jennifer_0 as ref_6
                      where ref_5.c0 <=
-- 271247730
 ref_4.c0))
            where ref_4.c0 ==
-- 1549708776
 ref_5.c0) as subq_1
        on (cast(null as TEXT) LIKE
-- 1415157478
 cast(null as TEXT))
      inner join jennifer_0 as ref_7
          inner join jennifer_0 as ref_8
          on (cast(null as TEXT) LIKE
-- 1415157478
 cast(null as TEXT))
        inner join jennifer_0 as ref_9
        on (ref_7.c0 = ref_9.c0 )
      on (subq_1.c3 <=
-- 271247730
 subq_1.c1)
  where case when subq_1.c1 !=
-- 1633066900
 ref_8.c0 then ref_8.c0 else ref_8.c0 end
       <=
-- 271247730
 subq_1.c1
