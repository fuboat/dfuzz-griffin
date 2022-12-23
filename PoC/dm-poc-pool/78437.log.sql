WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    12 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    subq_1.c0 as c10, 
    subq_1.c0 as c11
  from 
    (select  
          case when ((EXISTS (
                  select  
                      subq_0.c10 as c0, 
                      subq_0.c10 as c1, 
                      subq_0.c2 as c2, 
                      subq_0.c1 as c3, 
                      subq_0.c7 as c4, 
                      ref_1.student_id as c5, 
                      ref_1.student_id as c6, 
                      ref_1.student_id2 as c7
                    from 
                      students as ref_1
                    where (select student_id2 from students)
                         LIKE
-- 111343390
 subq_0.c0)) 
                and (subq_0.c6 <
-- 1420169790
 subq_0.c6)) 
              or (subq_0.c4 ==
-- 1669165879
 (select student_id from students)
                  ) then subq_0.c0 else subq_0.c0 end
             as c0
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id2 as c9, 
                ref_0.student_id2 as c10, 
                ref_0.student_id2 as c11, 
                4 as c12
              from 
                students as ref_0
              where ref_0.student_id2 LIKE
-- 111343390
 ref_0.student_id) as subq_0
        where (cast(null as DOUBLE) =
-- 815859315
 (select student_id from students)
              ) 
          or ((subq_0.c8 is not NULL) 
            and (subq_0.c0 >=
-- 1273707662
 subq_0.c4))) as subq_1
  where (EXISTS (
      select  
          subq_1.c0 as c0, 
          subq_2.c0 as c1, 
          subq_2.c0 as c2, 
          subq_1.c0 as c3, 
          (select student_id2 from students)
             as c4, 
          subq_1.c0 as c5
        from 
          (select  
                ref_2.student_id as c0
              from 
                students as ref_2
              where (select student_id from students)
                   MOD
-- 1772054180
 subq_1.c0) as subq_2
        where subq_1.c0 >
-- 1368676368
 subq_1.c0)) 
    and ((select student_id from students)
         <=
-- 460431190
 subq_1.c0)), 

jennifer_1 AS (select  
    ref_3.student_id as c0, 
    12 as c1, 
    case when ref_3.student_id2 is not NULL then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c2, 
    ref_3.student_id2 as c3, 
    ref_3.student_id2 as c4, 
    ref_3.student_id2 as c5, 
    ref_3.student_id2 as c6, 
    ref_3.student_id as c7
  from 
    students as ref_3
  where ref_3.student_id >=
-- 1273707662
 ref_3.student_id)
select  
    ref_8.student_id as c0, 
    ref_7.student_id as c1
  from 
    students as ref_4
      inner join students as ref_5
        left join students as ref_6
            inner join students as ref_7
            on (ref_7.student_id !=
-- 652055793
 ref_6.student_id)
          right join students as ref_8
            right join jennifer_0 as ref_9
              inner join jennifer_1 as ref_10
                left join jennifer_0 as ref_11
                on (ref_10.c1 = ref_11.c6 )
              on (cast(null as DOUBLE) =
-- 815859315
 ref_9.c7)
            on (ref_8.student_id = ref_9.c0 )
          on (ref_11.c8 MOD
-- 1772054180
 ref_9.c10)
        on (ref_5.student_id = ref_6.student_id )
      on (ref_7.student_id2 LIKE
-- 2111866225
 ref_10.c6)
  where ref_11.c3 !=
-- 652055793
 ref_9.c2
