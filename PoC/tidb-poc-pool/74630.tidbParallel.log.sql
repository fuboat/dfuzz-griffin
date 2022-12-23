select  
  subq_1.c0 as c0, 
  (select ttt from students3)
     as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3
from 
  (select  
        ref_2.ttt as c0
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id3 as c5
              from 
                students as ref_0
              where ref_0.student_id2 is not NULL) as subq_0
          left join students as ref_1
            inner join students3 as ref_2
              left join students as ref_3
              on (ref_3.student_id *
-- 1117142618
 ref_2.ttt)
            on ((ref_2.ttt OR
-- 70788355
 null) 
                and (ref_2.student_id4 |
-- 29777560
 ref_2.xxxxxxxx))
          on (subq_0.c4 = ref_2.student_id4 )
      where ref_1.student_id <
-- 2027907669
 VALUES
-- 2070199088
(
          ref_2.xxxxxxxx)) as subq_1
where (((subq_1.c0 AND
-- 661761152
 nullif(nullif((select student_id from students)
              ,
            12),
          case when EXISTS (
              select  
                  ref_4.student_id4 as c0, 
                  subq_1.c0 as c1, 
                  subq_1.c0 as c2
                from 
                  students3 as ref_4
                where ((ref_4.ttt >
-- 1566288819
 ref_4.xxxxxxxx) 
                    and (EXISTS (
                      select  
                          67 as c0, 
                          ref_4.ttt as c1, 
                          subq_1.c0 as c2, 
                          subq_1.c0 as c3, 
                          ref_4.student_id4 as c4, 
                          ref_5.student_id as c5, 
                          60 as c6, 
                          ref_5.student_id2 as c7, 
                          ref_4.ttt as c8, 
                          subq_1.c0 as c9, 
                          ref_5.student_id2 as c10
                        from 
                          students as ref_5
                        where (ref_4.ttt is not NULL) 
                          or (ref_5.student_id2 XOR
-- 1647149314
 subq_1.c0)))) 
                  or ((subq_1.c0 <
-- 159259470
 ref_4.student_id4) 
                    or (subq_1.c0 <=
-- 1447267605
 subq_1.c0))) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
            )) 
      or (case when (subq_1.c0 is NULL) 
            and ((90 is NULL) 
              or ((1<>1))) then subq_1.c0 else subq_1.c0 end
           ||
-- 1617876982
 case when 73 is not NULL then (select student_id from students)
             else (select student_id from students)
             end
          )) 
    and (subq_1.c0 MOD
-- 1941690360
 null)) 
  or ((subq_1.c0 is not NULL) 
    and ((subq_1.c0 is NULL) 
      and (EXISTS (
        select  
            ref_6.ttt as c0, 
            ref_6.xxxxxxxx as c1
          from 
            students3 as ref_6
          where (1<>1)))))