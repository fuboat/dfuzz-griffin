WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    (select student_id3 from students)
       as c1, 
    subq_0.c1 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          82 as c1
        from 
          students as ref_0
        where case when (ref_0.student_id2 is NULL) 
              or (ref_0.student_id <>
-- 1299302580
 ref_0.student_id) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             !=
-- 1058371774
 case when null !=
-- 977987422
 ref_0.student_id2 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as subq_0
  where COALESCE
-- 2121624772
(
      DEGREES
-- 506675260
(
        (select xxxxxxxx from students3)
          )) ^
-- 1772020847
 null)
select  
    subq_1.c1 as c0
  from 
    (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.ttt as c1, 
            ref_1.ttt as c2, 
            ref_1.xxxxxxxx as c3
          from 
            students3 as ref_1
          where ((ref_1.xxxxxxxx >
-- 1688156489
 ref_1.xxxxxxxx) 
              and ((((1=1)) 
                  or ((1=1))) 
                and (ref_1.xxxxxxxx !=
-- 1058371774
 ref_1.xxxxxxxx))) 
            or ((ref_1.student_id4 %
-- 176928911
 ref_1.student_id4) 
              or ((EXISTS (
                  select  
                      ref_2.ttt as c0, 
                      ref_1.xxxxxxxx as c1, 
                      ref_2.ttt as c2, 
                      ref_1.student_id4 as c3, 
                      ref_2.xxxxxxxx as c4, 
                      ref_1.xxxxxxxx as c5
                    from 
                      students3 as ref_2
                    where (ref_2.student_id4 LIKE
-- 990687681
 ref_1.ttt) 
                      and (ref_1.xxxxxxxx <
-- 899412819
 ref_2.ttt))) 
                and ((1=1))))) as subq_1
      left join students as ref_3
            right join students3 as ref_4
            on (ref_4.ttt LIKE
-- 842898927
 (select xxxxxxxx from students3)
                  )
          right join students3 as ref_5
          on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
        left join students3 as ref_6
        on (ref_5.xxxxxxxx XOR
-- 1003518947
 null)
      on (ref_6.xxxxxxxx XOR
-- 129851426
 ref_3.student_id3)
  where case when VALUES
-- 1003852790
(
          ref_6.ttt) !=
-- 2115393921
 ref_4.ttt then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       AND
-- 1543891187
 ref_3.student_id
