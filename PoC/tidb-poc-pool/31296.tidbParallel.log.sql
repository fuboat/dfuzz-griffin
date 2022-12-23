WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6
  from 
    (select  
          ref_1.student_id4 as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_0
              right join students3 as ref_1
                right join students3 as ref_2
                on ((EXISTS (
                      select  
                          (select student_id3 from students)
                             as c0, 
                          ref_1.xxxxxxxx as c1
                        from 
                          students3 as ref_3
                        where (1<>1))) 
                    and ((((1<>1)) 
                        or (((ref_2.ttt &&
-- 1774858888
 ref_1.ttt) 
                            and ((1<>1))) 
                          and (ref_2.xxxxxxxx &&
-- 1953380895
 ref_2.xxxxxxxx))) 
                      and ((select student_id from students)
                           !=
-- 1276036054
 ref_2.xxxxxxxx)))
              on (EXISTS (
                  select  
                      ref_2.student_id4 as c0, 
                      ref_4.student_id as c1, 
                      ref_4.student_id2 as c2, 
                      ref_2.ttt as c3, 
                      46 as c4
                    from 
                      students as ref_4
                    where (1=1)))
            right join students3 as ref_5
            on (ref_0.xxxxxxxx >
-- 2079751732
 ref_1.student_id4)
        where case when ref_2.xxxxxxxx >
-- 589993714
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             ||
-- 820791421
 ref_1.xxxxxxxx) as subq_0
  where case when (((1=1)) 
          and ((select xxxxxxxx from students3)
               ^
-- 1571030484
 (select xxxxxxxx from students3)
              )) 
        or (null AND
-- 1415590277
 subq_0.c1) then (select ttt from students3)
         else (select ttt from students3)
         end
       &
-- 141109147
 nullif(nullif(case when subq_0.c1 |
-- 263836750
 subq_0.c1 then null else null end
          ,
        VALUES
-- 1575406133
(
          subq_0.c1)),
      null)), 

jennifer_1 AS (select  
    subq_1.c2 as c0, 
    case when ((subq_1.c4 <
-- 1804203453
 subq_1.c9) 
          and (subq_1.c9 <>
-- 302727392
 subq_1.c1)) 
        and (((subq_1.c9 >
-- 1970674209
 subq_1.c9) 
            and (subq_1.c0 %
-- 1726491028
 subq_1.c7)) 
          or (((EXISTS (
                select  
                    ref_9.xxxxxxxx as c0
                  from 
                    students3 as ref_9
                  where EXISTS (
                    select  
                        (select student_id3 from students)
                           as c0, 
                        65 as c1, 
                        ref_9.student_id4 as c2, 
                        ref_10.student_id2 as c3, 
                        ref_10.student_id as c4, 
                        subq_1.c4 as c5
                      from 
                        students as ref_10
                      where subq_1.c1 >
-- 589993714
 (select xxxxxxxx from students3)
                          ))) 
              or (subq_1.c10 !=
-- 1543740085
 subq_1.c9)) 
            or ((subq_1.c7 MOD
-- 1368626047
 subq_1.c1) 
              or (subq_1.c10 is NULL)))) then subq_1.c10 else subq_1.c10 end
       as c1
  from 
    (select  
          ref_8.student_id3 as c0, 
          ref_7.xxxxxxxx as c1, 
          ref_6.student_id4 as c2, 
          case when (1<>1) then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
             as c3, 
          66 as c4, 
          case when ref_7.ttt /
-- 818837669
 ref_8.student_id2 then ref_8.student_id3 else ref_8.student_id3 end
             as c5, 
          ref_8.student_id3 as c6, 
          ref_7.ttt as c7, 
          ref_8.student_id2 as c8, 
          (select ttt from students3)
             as c9, 
          ref_8.student_id3 as c10
        from 
          students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.xxxxxxxx >=
-- 1186767066
 ref_6.xxxxxxxx)
            inner join students as ref_8
            on (((ref_6.xxxxxxxx &
-- 186620169
 ref_8.student_id) 
                  and (null ^
-- 1924217419
 ref_6.ttt)) 
                and ((ref_6.xxxxxxxx is not NULL) 
                  or (ref_7.student_id4 &&
-- 27161948
 ref_6.ttt)))
        where ref_8.student_id2 <
-- 724093979
 ref_8.student_id2) as subq_1
  where (subq_1.c3 <
-- 1248221310
 subq_1.c9) 
    and (EXISTS (
      select  
          subq_1.c9 as c0, 
          ref_11.student_id2 as c1, 
          ref_11.student_id3 as c2, 
          subq_1.c9 as c3, 
          (select student_id4 from students3)
             as c4, 
          ref_11.student_id as c5, 
          (select student_id3 from students)
             as c6, 
          ref_11.student_id as c7, 
          subq_1.c8 as c8, 
          ref_11.student_id3 as c9
        from 
          students as ref_11
        where subq_1.c3 <
-- 1248221310
 null)))
select  
    ref_17.ttt as c0, 
    ref_13.ttt as c1, 
    subq_2.c8 as c2, 
    ref_18.c6 as c3, 
    subq_2.c4 as c4, 
    subq_2.c6 as c5, 
    subq_2.c0 as c6, 
    subq_3.c1 as c7, 
    ref_16.c1 as c8
  from 
    (select  
              ref_12.c6 as c0, 
              ref_12.c3 as c1, 
              ref_12.c6 as c2, 
              ref_12.c5 as c3, 
              ref_12.c2 as c4, 
              ref_12.c0 as c5, 
              ref_12.c4 as c6, 
              ref_12.c4 as c7, 
              ref_12.c4 as c8, 
              ref_12.c4 as c9
            from 
              jennifer_0 as ref_12
            where ref_12.c4 <
-- 1021843957
 null) as subq_2
        inner join students3 as ref_13
              inner join jennifer_0 as ref_14
                right join students as ref_15
                on ((ref_14.c1 /
-- 370892812
 (select xxxxxxxx from students3)
                        ) 
                    and (ref_14.c1 is NULL))
              on (((1<>1)) 
                  and (ref_13.xxxxxxxx <=
-- 325068642
 ref_13.ttt))
            left join jennifer_1 as ref_16
            on (ref_14.c1 XOR
-- 1314339056
 ref_13.xxxxxxxx)
          inner join students3 as ref_17
              inner join jennifer_0 as ref_18
              on (((ref_17.xxxxxxxx >=
-- 1186767066
 ref_17.xxxxxxxx) 
                    or ((ref_18.c5 ||
-- 1856947694
 ref_18.c3) 
                      and ((1<>1)))) 
                  and ((ref_18.c4 ||
-- 416747832
 ref_17.xxxxxxxx) 
                    or (ref_18.c6 <
-- 1804203453
 ref_17.ttt)))
            right join jennifer_1 as ref_19
            on (ref_17.xxxxxxxx >
-- 589993714
 ref_17.xxxxxxxx)
          on (((1<>1)) 
              and ((1=1)))
        on (subq_2.c9 = ref_14.c1 )
      inner join (select  
            ref_20.c5 as c0, 
            ref_20.c1 as c1
          from 
            jennifer_0 as ref_20
          where (1<>1)) as subq_3
      on (77 is not NULL)
  where ref_18.c3 is NULL
