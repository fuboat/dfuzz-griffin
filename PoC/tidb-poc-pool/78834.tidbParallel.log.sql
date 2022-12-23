select  
  subq_0.c0 as c0, 
  subq_0.c3 as c1, 
  subq_0.c1 as c2, 
  subq_0.c2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c3 as c6, 
  subq_0.c1 as c7, 
  subq_0.c1 as c8, 
  case when subq_0.c1 |
-- 1550660427
 subq_0.c4 then subq_0.c4 else subq_0.c4 end
     as c9
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_6.student_id3 as c1, 
        ref_3.student_id as c2, 
        ref_2.ttt as c3, 
        TIME_FORMAT
-- 2055653639
(
          ref_5.student_id2,
          ref_8.student_id2) as c4
      from 
        students as ref_0
            left join students3 as ref_1
              left join students3 as ref_2
                inner join students as ref_3
                on (((1=1)) 
                    and ((ref_2.student_id4 is not NULL) 
                      and ((((1=1)) 
                          or (ref_2.xxxxxxxx OR
-- 23194568
 ref_2.xxxxxxxx)) 
                        or (((1=1)) 
                          or ((select xxxxxxxx from students3)
                               XOR
-- 838452351
 ref_2.ttt)))))
              on (((ref_2.ttt OR
-- 354683366
 ref_1.ttt) 
                    and (ref_1.ttt =
-- 1829660787
 ref_1.xxxxxxxx)) 
                  or (((ref_2.student_id4 %
-- 1011457637
 ref_2.xxxxxxxx) 
                      or (ref_3.student_id2 ||
-- 1570714601
 ref_2.xxxxxxxx)) 
                    or (ref_3.student_id3 &
-- 1540452375
 ref_3.student_id)))
            on (ref_0.student_id2 is not NULL)
          inner join students as ref_4
                inner join students as ref_5
                on (null <=
-- 764308144
 (select ttt from students3)
                      )
              right join students as ref_6
              on ((1<>1))
            left join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id = ref_8.student_id )
            on ((select ttt from students3)
                   %
-- 371371000
 (select ttt from students3)
                  )
          on (ref_0.student_id2 = ref_7.student_id )
      where ref_7.student_id3 is NULL) as subq_0
where ((case when subq_0.c1 is NULL then subq_0.c2 else subq_0.c2 end
         =
-- 2037130398
 null) 
    or ((subq_0.c2 is not NULL) 
      and (VALUES
-- 1760571470
(
          subq_0.c4) %
-- 809005548
 subq_0.c1))) 
  or (subq_0.c3 !=
-- 1512127295
 subq_0.c0)