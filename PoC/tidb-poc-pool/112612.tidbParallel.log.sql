select  
  subq_0.c2 as c0, 
  (select ttt from students3)
     as c1, 
  case when subq_0.c3 is NULL then atan
-- 1769789348
(
      subq_0.c0,
      subq_0.c0) else atan
-- 1769789348
(
      subq_0.c0,
      subq_0.c0) end
     as c2, 
  subq_0.c2 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5, 
  case when case when subq_0.c1 &&
-- 660260756
 (select xxxxxxxx from students3)
             then coalesce(case when ((subq_0.c2 is not NULL) 
                or (subq_0.c3 |
-- 962033002
 null)) 
              or ((subq_0.c1 is NULL) 
                or (subq_0.c0 ^
-- 553160358
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) else coalesce(case when ((subq_0.c2 is not NULL) 
                or (subq_0.c3 |
-- 962033002
 null)) 
              or ((subq_0.c1 is NULL) 
                or (subq_0.c0 ^
-- 553160358
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) end
         &&
-- 2007905771
 coalesce(LOAD_FILE
-- 903633726
(
          (select student_id4 from students3)
            ),
        subq_0.c1) then subq_0.c2 else subq_0.c2 end
     as c6, 
  97 as c7, 
  20 as c8, 
  subq_0.c1 as c9, 
  subq_0.c0 as c10, 
  left
-- 419708675
(
    76,
    OCT
-- 475777610
(
      subq_0.c1)) as c11, 
  subq_0.c0 as c12, 
  subq_0.c1 as c13, 
  subq_0.c0 as c14, 
  (select student_id from students)
     as c15, 
  subq_0.c1 as c16, 
  subq_0.c1 as c17, 
  subq_0.c3 as c18, 
  subq_0.c2 as c19, 
  (select ttt from students3)
     as c20
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_7.ttt as c1, 
        ref_10.student_id4 as c2, 
        ref_2.student_id3 as c3
      from 
        students3 as ref_0
                inner join students as ref_1
                on ((ref_0.ttt AND
-- 1129033333
 ref_1.student_id3) 
                    or (ref_0.ttt ^
-- 941804289
 ref_0.ttt))
              inner join students as ref_2
                right join students as ref_3
                on (ref_2.student_id is not NULL)
              on ((ref_1.student_id2 >=
-- 822262754
 (select student_id4 from students3)
                      ) 
                  or (ref_0.ttt <=
-- 1789376348
 ref_0.ttt))
            inner join students as ref_4
            on ((1<>1))
          left join students3 as ref_5
            inner join students3 as ref_6
                right join students3 as ref_7
                  right join students as ref_8
                  on (((ref_7.xxxxxxxx XOR
-- 1983228458
 ref_7.xxxxxxxx) 
                        or (EXISTS (
                          select  
                              ref_7.xxxxxxxx as c0
                            from 
                              students as ref_9
                            where (1=1)))) 
                      or (ref_7.xxxxxxxx <=
-- 559412924
 ref_8.student_id2))
                on (ref_7.ttt is not NULL)
              left join students3 as ref_10
              on (null &
-- 1374344043
 ref_7.xxxxxxxx)
            on (ref_5.student_id4 = ref_10.student_id4 )
          on (ref_3.student_id3 is not NULL)
      where ref_10.xxxxxxxx >=
-- 777210498
 ref_10.xxxxxxxx) as subq_0
where VALUES
-- 1449508341
(
    subq_0.c2) OR
-- 318561886
 MONTHNAME
-- 475122431
(
    subq_0.c1)