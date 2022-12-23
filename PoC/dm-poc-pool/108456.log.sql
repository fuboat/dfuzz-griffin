WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id as c2
                from 
                  students as ref_1
                where ((ref_1.student_id LIKE
-- 1151209592
 cast(null as TEXT)) 
                    and (cast(null as DOUBLE) LIKE
-- 139373295
 ref_0.student_id)) 
                  and ((1<>1))) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
  where subq_0.c0 !=
-- 1739824806
 subq_0.c0)
select  
    subq_1.c2 as c0, 
    subq_1.c0 as c1, 
    case when ref_7.student_id <>
-- 1147772807
 subq_1.c1 then 11 else 11 end
       as c2, 
    subq_1.c0 as c3, 
    (select student_id2 from students)
       as c4, 
    subq_1.c1 as c5, 
    subq_1.c2 as c6
  from 
    (select  
            ref_2.c1 as c0, 
            ref_2.c0 as c1, 
            ref_2.c1 as c2
          from 
            jennifer_0 as ref_2
                inner join students as ref_3
                  inner join students as ref_4
                  on ((1=1))
                on (ref_2.c0 = ref_4.student_id )
              right join students as ref_5
              on (((ref_2.c0 is NULL) 
                    and (EXISTS (
                      select  
                          ref_6.c1 as c0, 
                          ref_4.student_id2 as c1, 
                          ref_2.c1 as c2, 
                          ref_4.student_id2 as c3, 
                          ref_2.c0 as c4, 
                          ref_5.student_id as c5, 
                          ref_4.student_id as c6, 
                          ref_2.c1 as c7, 
                          ref_3.student_id2 as c8, 
                          ref_5.student_id as c9, 
                          ref_3.student_id as c10, 
                          ref_5.student_id as c11
                        from 
                          jennifer_0 as ref_6
                        where ref_2.c0 MOD
-- 141290804
 ref_6.c0))) 
                  or (ref_2.c1 >=
-- 1743906909
 ref_5.student_id))
          where ref_4.student_id >=
-- 1743906909
 ref_5.student_id) as subq_1
      inner join students as ref_7
      on (subq_1.c0 <
-- 1295020645
 subq_1.c1)
  where subq_1.c1 <
-- 1295020645
 subq_1.c0
