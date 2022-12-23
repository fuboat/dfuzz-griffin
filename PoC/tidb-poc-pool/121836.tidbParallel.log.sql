select  
  ref_5.student_id as c0, 
  63 as c1, 
  ref_4.student_id as c2, 
  ref_8.student_id2 as c3, 
  ref_7.student_id4 as c4, 
  ref_8.student_id2 as c5, 
  md5
-- 498709779
(
    77) as c6, 
  ref_7.ttt as c7, 
  NOT
-- 1558045108
(
    subq_0.c1) as c8, 
  subq_0.c1 as c9, 
  ref_3.xxxxxxxx as c10, 
  ref_12.ttt as c11, 
  ref_5.student_id3 as c12, 
  (select student_id from students)
     as c13, 
  ref_4.student_id3 as c14, 
  ref_4.student_id2 as c15, 
  case when ref_12.ttt !=
-- 1700583178
 ref_2.student_id2 then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
     as c16, 
  case when (ref_6.ttt &
-- 2053532090
 ref_10.xxxxxxxx) 
      or ((1=1)) then ref_12.xxxxxxxx else ref_12.xxxxxxxx end
     as c17, 
  ref_10.student_id4 as c18, 
  77 as c19, 
  ref_6.ttt as c20, 
  ref_2.student_id3 as c21, 
  ref_0.student_id4 as c22, 
  left
-- 1629250277
(
    nullif(ref_0.ttt,
      ref_12.ttt),
    ref_6.xxxxxxxx) as c23, 
  ref_12.ttt as c24
from 
  students3 as ref_0
        inner join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id3 as c1
            from 
              students as ref_1
            where ref_1.student_id2 is not NULL) as subq_0
        on ((ref_0.xxxxxxxx <=
-- 1015473649
 ref_0.ttt) 
            or (((select student_id from students)
                   <
-- 268598907
 subq_0.c0) 
              or (subq_0.c1 ||
-- 1537763603
 subq_0.c1)))
      inner join students as ref_2
            inner join students3 as ref_3
            on (((1=1)) 
                or ((ref_2.student_id3 &
-- 1894638889
 ref_3.ttt) 
                  or (((1=1)) 
                    or ((1<>1)))))
          right join students as ref_4
                left join students as ref_5
                on (ref_4.student_id3 is NULL)
              inner join students3 as ref_6
                  left join students3 as ref_7
                  on (ref_7.xxxxxxxx <
-- 1929015271
 ref_6.xxxxxxxx)
                inner join students as ref_8
                on (ref_8.student_id is not NULL)
              on ((((ref_7.ttt LIKE
-- 193030291
 ref_6.ttt) 
                      and ((1<>1))) 
                    and (ref_8.student_id2 /
-- 2029489547
 ref_8.student_id)) 
                  or ((ref_5.student_id2 is not NULL) 
                    and (ref_4.student_id XOR
-- 897527544
 (select student_id4 from students3)
                        )))
            inner join students3 as ref_9
            on (ref_7.ttt *
-- 367851507
 ref_7.xxxxxxxx)
          on ((select student_id from students)
                 is not NULL)
        right join students3 as ref_10
        on (ref_7.xxxxxxxx |
-- 613890976
 ref_3.xxxxxxxx)
      on (subq_0.c0 = ref_2.student_id )
    inner join students as ref_11
      left join students3 as ref_12
      on (ref_12.xxxxxxxx ^
-- 751598256
 (select student_id4 from students3)
            )
    on (ref_8.student_id3 = ref_11.student_id )
where (EXISTS (
    select  
        ref_0.xxxxxxxx as c0, 
        (select student_id2 from students)
           as c1, 
        ref_8.student_id3 as c2
      from 
        students3 as ref_13
          right join students3 as ref_14
          on (ref_13.xxxxxxxx &
-- 1960539718
 ref_3.xxxxxxxx)
      where ref_14.xxxxxxxx |
-- 89495988
 (select ttt from students3)
          )) 
  and ((ref_0.xxxxxxxx ||
-- 1895143152
 VALUES
-- 492249145
(
        ref_6.ttt)) 
    or (((1=1)) 
      and ((ref_6.ttt /
-- 50575063
 ref_7.xxxxxxxx) 
        or (ref_0.xxxxxxxx OR
-- 519810318
 ref_12.xxxxxxxx))))