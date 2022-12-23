select  
  case when (select student_id4 from students3)
         XOR
-- 1871101213
 subq_1.c0 then (select student_id from students)
       else (select student_id from students)
       end
     as c0, 
  ref_3.student_id3 as c1, 
  (select xxxxxxxx from students3)
     as c2
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.ttt as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where ref_0.student_id4 >
-- 1639036989
 ref_0.student_id4) as subq_0
    left join (select  
              ref_1.ttt as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_1.student_id4 as c2, 
              ref_1.xxxxxxxx as c3, 
              ref_1.ttt as c4, 
              ref_1.ttt as c5
            from 
              students3 as ref_1
            where ref_1.student_id4 /
-- 118392717
 ref_1.student_id4) as subq_1
        left join students3 as ref_2
            inner join students as ref_3
              inner join students as ref_4
                  right join students as ref_5
                  on ((((select xxxxxxxx from students3)
                             OR
-- 377069810
 (select student_id4 from students3)
                            ) 
                        and ((select ttt from students3)
                             LIKE
-- 610011295
 ref_4.student_id2)) 
                      or (((select xxxxxxxx from students3)
                             <
-- 338680754
 ref_4.student_id2) 
                        or ((ref_4.student_id is NULL) 
                          and (ref_5.student_id3 is NULL))))
                left join students3 as ref_6
                on (ref_5.student_id2 is NULL)
              on (ref_6.xxxxxxxx &
-- 2092697173
 ref_4.student_id)
            on ((ref_2.ttt is NULL) 
                or (ref_2.ttt >
-- 1543008732
 ref_6.xxxxxxxx))
          inner join students as ref_7
          on ((select xxxxxxxx from students3)
                 OR
-- 377069810
 ref_3.student_id2)
        on (ref_7.student_id2 is NULL)
      inner join students as ref_8
          right join students3 as ref_9
            left join students as ref_10
              inner join students3 as ref_11
              on (((ref_11.ttt &
-- 1533848504
 ref_11.xxxxxxxx) 
                    or (ref_11.ttt <
-- 135771520
 ref_11.ttt)) 
                  and ((ref_11.xxxxxxxx |
-- 1140394573
 ref_11.ttt) 
                    and (ref_11.xxxxxxxx %
-- 2022224314
 ref_11.ttt)))
            on (ref_9.xxxxxxxx AND
-- 36171660
 ref_9.ttt)
          on (ref_11.ttt >
-- 1543008732
 ref_9.xxxxxxxx)
        inner join students as ref_12
        on (ref_10.student_id2 = ref_12.student_id )
      on ((1<>1))
    on (subq_1.c1 =
-- 1971974089
 ref_10.student_id2)
where case when (1=1) then VALUES
-- 1261440312
(
      subq_0.c4) else VALUES
-- 1261440312
(
      subq_0.c4) end
     <>
-- 357744080
 subq_1.c3