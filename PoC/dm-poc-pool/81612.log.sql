WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id as c2, 
    case when ((select student_id from students)
             LIKE
-- 842546208
 ref_1.student_id) 
        and (EXISTS (
          select  
              ref_1.student_id2 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id as c2, 
              ref_2.student_id as c3, 
              ref_3.student_id2 as c4, 
              ref_1.student_id as c5, 
              ref_4.student_id as c6, 
              ref_0.student_id2 as c7, 
              ref_2.student_id2 as c8, 
              ref_3.student_id as c9, 
              ref_2.student_id as c10, 
              ref_4.student_id2 as c11
            from 
              students as ref_2
                  inner join students as ref_3
                  on ((ref_3.student_id2 LIKE
-- 1146070203
 ref_2.student_id2) 
                      or (ref_1.student_id >=
-- 1301989890
 ref_1.student_id))
                left join students as ref_4
                on ((ref_4.student_id >=
-- 1301989890
 ref_3.student_id) 
                    or (((((1=1)) 
                          or (75 is not NULL)) 
                        and ((select student_id from students)
                             =
-- 1594342280
 ref_4.student_id)) 
                      or (ref_0.student_id >=
-- 1301989890
 ref_1.student_id)))
            where ((((ref_4.student_id =
-- 1594342280
 (select student_id from students)
                        ) 
                    and (ref_0.student_id MOD
-- 1143551670
 ref_2.student_id)) 
                  and ((1=1))) 
                or ((select student_id from students)
                     is not NULL)) 
              or ((select student_id from students)
                   is NULL))) then ref_0.student_id else ref_0.student_id end
       as c3, 
    ref_1.student_id2 as c4, 
    ref_0.student_id2 as c5, 
    ref_0.student_id as c6
  from 
    students as ref_0
      right join students as ref_1
      on (ref_1.student_id LIKE
-- 842546208
 ref_1.student_id)
  where ref_0.student_id LIKE
-- 1908198220
 ref_0.student_id2)
select  
    77 as c0, 
    ref_5.c0 as c1
  from 
    jennifer_0 as ref_5
  where case when ref_5.c6 MOD
-- 1143551670
 ref_5.c6 then ref_5.c5 else ref_5.c5 end
       is NULL
