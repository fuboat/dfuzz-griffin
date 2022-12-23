select  
  subq_1.c0 as c0
from 
  (select  
        ref_2.ttt as c0
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3
              from 
                students as ref_0
              where (select ttt from students3)
                   MOD
-- 2126925575
 (select ttt from students3)
                  ) as subq_0
          inner join students as ref_1
                left join students3 as ref_2
                  left join students as ref_3
                  on (((1=1)) 
                      and ((1=1)))
                on (4 <
-- 1498664542
 ref_2.xxxxxxxx)
              right join students3 as ref_4
              on (((EXISTS (
                      select  
                          ref_4.xxxxxxxx as c0, 
                          ref_5.student_id as c1, 
                          29 as c2
                        from 
                          students as ref_5
                        where (1<>1))) 
                    and (ref_4.xxxxxxxx AND
-- 1065261921
 ref_3.student_id3)) 
                  or ((ref_3.student_id is NULL) 
                    and (EXISTS (
                      select  
                          ref_4.xxxxxxxx as c0
                        from 
                          students3 as ref_6
                        where (1<>1)))))
            inner join students3 as ref_7
            on (ref_4.xxxxxxxx LIKE
-- 2112778398
 ref_1.student_id2)
          on (null ^
-- 638610391
 ref_1.student_id)
      where subq_0.c3 XOR
-- 1460097567
 ref_4.xxxxxxxx) as subq_1
where ((VALUES
-- 1549218751
(
        subq_1.c0) %
-- 1338620985
 case when (77 !=
-- 388568830
 subq_1.c0) 
          or ((1=1)) then 93 else 93 end
        ) 
    or ((select xxxxxxxx from students3)
         =
-- 691276274
 subq_1.c0)) 
  and (null <=
-- 177459948
 case when ((1=1)) 
        and ((1<>1)) then subq_1.c0 else subq_1.c0 end
      )