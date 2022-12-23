select  
  ref_5.student_id4 as c0, 
  ref_2.student_id as c1, 
  ref_11.student_id2 as c2, 
  ref_0.student_id2 as c3, 
  case when ((subq_0.c0 <
-- 392035568
 ref_3.xxxxxxxx) 
        and (ref_10.student_id is NULL)) 
      or (WEIGHT_STRING
-- 298200077
(
          ref_6.student_id) is not NULL) then subq_1.c1 else subq_1.c1 end
     as c4, 
  ref_10.student_id2 as c5, 
  ref_1.xxxxxxxx as c6, 
  nullif(ref_5.xxxxxxxx,
    ref_5.xxxxxxxx) as c7, 
  ref_1.ttt as c8, 
  ref_12.student_id3 as c9, 
  ref_6.student_id2 as c10, 
  ref_3.student_id4 as c11, 
  ref_13.student_id3 as c12, 
  case when ref_11.student_id3 is NULL then coalesce(ref_4.student_id4,
      ref_8.student_id2) else coalesce(ref_4.student_id4,
      ref_8.student_id2) end
     as c13, 
  coalesce(ref_7.student_id3,
    ref_8.student_id) as c14
from 
  students as ref_0
          right join students3 as ref_1
            inner join students as ref_2
                inner join students3 as ref_3
                on (ref_3.ttt <>
-- 1501252996
 ref_2.student_id)
              right join students3 as ref_4
              on (ref_2.student_id3 = ref_4.student_id4 )
            on (((select ttt from students3)
                     >
-- 915256190
 ref_2.student_id2) 
                and (ref_4.xxxxxxxx is NULL))
          on (((1<>1)) 
              and ((ref_2.student_id2 |
-- 395279207
 ref_3.student_id4) 
                or (((1<>1)) 
                  or ((ref_0.student_id3 AND
-- 1144278050
 ref_3.xxxxxxxx) 
                    or ((((ref_2.student_id3 ||
-- 76593093
 ref_1.ttt) 
                          and ((1<>1))) 
                        or ((ref_1.xxxxxxxx LIKE
-- 733053144
 ref_0.student_id) 
                          or ((ref_1.ttt OR
-- 1281830857
 null) 
                            and ((((1=1)) 
                                and ((select student_id4 from students3)
                                     <>
-- 1943327684
 ref_3.student_id4)) 
                              or ((1=1)))))) 
                      or (ref_4.xxxxxxxx =
-- 2006811972
 ref_1.student_id4))))))
        right join students3 as ref_5
            inner join students as ref_6
                left join students as ref_7
                on (ref_6.student_id = ref_7.student_id )
              left join students as ref_8
                inner join students as ref_9
                  inner join students as ref_10
                  on (73 ||
-- 1502781486
 ref_10.student_id)
                on (ref_8.student_id3 = ref_10.student_id )
              on ((select ttt from students3)
                     &
-- 1374344043
 (select xxxxxxxx from students3)
                    )
            on (ref_9.student_id MOD
-- 1989806367
 ref_5.ttt)
          right join students as ref_11
            inner join students as ref_12
              left join students as ref_13
              on ((((EXISTS (
                        select distinct 
                            (select student_id3 from students)
                               as c0, 
                            ref_14.student_id2 as c1
                          from 
                            students as ref_14
                          where (select xxxxxxxx from students3)
                               >
-- 964445884
 null)) 
                      or ((select ttt from students3)
                           ^
-- 712633417
 (select ttt from students3)
                          )) 
                    and (67 LIKE
-- 1472576335
 ref_12.student_id2)) 
                  or (EXISTS (
                    select  
                        ref_13.student_id3 as c0, 
                        ref_13.student_id2 as c1, 
                        (select ttt from students3)
                           as c2, 
                        ref_12.student_id2 as c3, 
                        ref_12.student_id3 as c4, 
                        ref_15.student_id3 as c5, 
                        ref_15.student_id3 as c6, 
                        ref_15.student_id3 as c7
                      from 
                        students as ref_15
                      where ref_15.student_id2 is not NULL)))
            on (null <>
-- 1662739668
 null)
          on ((1<>1))
        on (((1=1)) 
            and ((ref_5.xxxxxxxx MOD
-- 1369602726
 ref_10.student_id3) 
              or (((1<>1)) 
                or (((1=1)) 
                  and (ref_4.xxxxxxxx <=
-- 619290071
 ref_8.student_id3)))))
      left join (select  
            ref_16.xxxxxxxx as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_16.student_id4 as c2, 
            ref_16.student_id4 as c3, 
            ref_16.ttt as c4, 
            31 as c5, 
            ref_16.xxxxxxxx as c6, 
            ref_16.ttt as c7, 
            ref_16.ttt as c8, 
            ref_16.xxxxxxxx as c9, 
            ref_16.ttt as c10
          from 
            students3 as ref_16
          where (ref_16.student_id4 MOD
-- 1276673168
 ref_16.xxxxxxxx) 
            or (ref_16.student_id4 =
-- 155789224
 ref_16.xxxxxxxx)) as subq_0
      on (ref_1.xxxxxxxx ||
-- 1269400346
 subq_0.c6)
    left join (select  
          9 as c0, 
          ref_17.ttt as c1, 
          ref_17.ttt as c2
        from 
          students3 as ref_17
        where (1<>1)) as subq_1
    on (ref_2.student_id3 = subq_1.c0 )
where (null *
-- 116087764
 ref_8.student_id2) 
  or (subq_0.c0 *
-- 1982275856
 VALUES
-- 761267672
(
      ref_4.ttt))